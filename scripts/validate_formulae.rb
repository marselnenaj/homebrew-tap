#!/usr/bin/env ruby
# frozen_string_literal: true

require "digest"
require "net/http"
require "uri"

ALLOWED_HOSTS = %w[
  github.com
  objects.githubusercontent.com
  release-assets.githubusercontent.com
].freeze
MAX_DOWNLOAD_BYTES = 100 * 1024 * 1024
MAX_REDIRECTS = 5

def fail_with(msg)
  warn "ERROR: #{msg}"
  exit 1
end

def fetch_sha256(url_str)
  current = URI.parse(url_str)
  redirects = 0

  loop do
    fail_with("Non-HTTPS URL: #{current}") unless current.is_a?(URI::HTTPS)
    unless ALLOWED_HOSTS.include?(current.host)
      fail_with("Disallowed host in download/redirect chain: #{current.host}")
    end

    http = Net::HTTP.new(current.host, current.port)
    http.use_ssl = true
    http.open_timeout = 15
    http.read_timeout = 60

    req = Net::HTTP::Get.new(current.request_uri)
    req["User-Agent"] = "homebrew-tap-validator"

    digest = Digest::SHA256.new
    total = 0

    http.request(req) do |res|
      case res
      when Net::HTTPRedirection
        redirects += 1
        fail_with("Too many redirects for #{url_str}") if redirects > MAX_REDIRECTS
        location = res["location"]
        fail_with("Redirect missing Location header for #{current}") if location.nil? || location.empty?
        current = URI.join(current.to_s, location)
        break
      when Net::HTTPSuccess
        res.read_body do |chunk|
          total += chunk.bytesize
          fail_with("Download exceeds #{MAX_DOWNLOAD_BYTES} bytes for #{url_str}") if total > MAX_DOWNLOAD_BYTES
          digest.update(chunk)
        end
        fail_with("Empty download body for #{url_str}") if total.zero?
        return digest.hexdigest
      else
        fail_with("HTTP #{res.code} fetching #{current}")
      end
    end
  end
end

verify_remote = ARGV.include?("--verify-remote")
formulae = Dir.glob(File.expand_path("../Formula/*.rb", __dir__)).sort
fail_with("No formulae found in Formula/*.rb") if formulae.empty?

formulae.each do |path|
  rel = File.basename(path)
  content = File.read(path, encoding: "UTF-8")

  # 1. Compile check via RubyVM
  begin
    RubyVM::InstructionSequence.compile_file(path)
  rescue SyntaxError => e
    fail_with("#{rel}: Ruby syntax error: #{e.message}")
  end

  # 2. Required metadata and blocks
  fail_with("#{rel}: missing Formula subclass") unless content.match?(/^class\s+[A-Z][A-Za-z0-9_]*\s+<\s+Formula\b/)
  fail_with("#{rel}: missing desc") unless content.match?(/^\s+desc\s+"[^"]+"/)
  fail_with("#{rel}: missing HTTPS homepage") unless content.match?(/^\s+homepage\s+"https:\/\/[^"]+"/)
  fail_with("#{rel}: missing license") unless content.match?(/^\s+license\s+"[^"]+"/)
  fail_with("#{rel}: missing def install") unless content.match?(/^\s+def install\b/)
  fail_with("#{rel}: missing test do") unless content.match?(/^\s+test do\b/)

  explicit_version = content.match(/^\s+version\s+"([0-9]+\.[0-9]+\.[0-9]+(?:-[A-Za-z0-9.-]+)?)"/)&.[](1)
  url_versions = content.scan(%r{/releases/download/v([0-9]+\.[0-9]+\.[0-9]+(?:-[A-Za-z0-9.-]+)?)/}).flatten.uniq
  fail_with("#{rel}: URLs must all reference the same semver tag") if url_versions.size != 1
  version = explicit_version || url_versions.first

  # 3. URL and SHA-256 pairs
  pairs = []
  pending_url = nil
  content.each_line.with_index(1) do |line, lineno|
    if (m = line.match(/^\s+url\s+"([^"]+)"/))
      fail_with("#{rel}:#{lineno}: url without preceding sha256") if pending_url
      pending_url = m[1]
    elsif (m = line.match(/^\s+sha256\s+"([^"]+)"/))
      fail_with("#{rel}:#{lineno}: sha256 without preceding url") unless pending_url
      pairs << [pending_url, m[1]]
      pending_url = nil
    end
  end
  fail_with("#{rel}: trailing url without sha256") if pending_url
  fail_with("#{rel}: no url/sha256 pairs found") if pairs.empty?

  seen_urls = {}
  seen_shas = {}
  pairs.each do |url, sha|
    uri = URI.parse(url)
    fail_with("#{rel}: URL must be HTTPS: #{url}") unless uri.is_a?(URI::HTTPS)
    fail_with("#{rel}: URL host must be github.com: #{url}") unless uri.host == "github.com"
    unless uri.path.start_with?("/marselnenaj/")
      fail_with("#{rel}: URL path must be under /marselnenaj/: #{url}")
    end
    fail_with("#{rel}: URL does not reference v#{version}: #{url}") unless url.include?("v#{version}")
    fail_with("#{rel}: invalid sha256 format '#{sha}'") unless sha.match?(/\A[0-9a-f]{64}\z/)
    fail_with("#{rel}: duplicate URL #{url}") if seen_urls[url]
    fail_with("#{rel}: duplicate sha256 #{sha}") if seen_shas[sha]
    seen_urls[url] = true
    seen_shas[sha] = true

    if verify_remote
      actual = fetch_sha256(url)
      if actual != sha
        fail_with("#{rel}: SHA-256 mismatch for #{url}: expected #{sha}, got #{actual}")
      end
      puts "OK (remote verified): #{url}"
    end
  end

  puts "OK: #{rel} (version #{version}, #{pairs.size} artifact(s))"
end
