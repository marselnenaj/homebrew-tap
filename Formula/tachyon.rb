class Tachyon < Formula
  desc "Single-binary world geocoder in Rust, Photon API compatible"
  homepage "https://github.com/marselnenaj/tachyon"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.1/tachyon-v0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "1cec28d822275ce97a9f54fb815878bc208a080f408205f7251d169a7d9c7bb0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.1/tachyon-v0.2.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e31268c2e64d3cde05a1e574ee9e88e9e24fee81b22f109217b85d8a51bfaf17"
    end
    on_intel do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.1/tachyon-v0.2.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "437c06f39d7bd5d387679161638bd7611f31623fb3061be22bb4a4125ea0bebc"
    end
  end

  def install
    bin.install "tachyon"
  end

  test do
    assert_match "tachyon", shell_output("#{bin}/tachyon --help")
  end
end
