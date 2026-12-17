class Tachyon < Formula
  desc "Single-binary world geocoder in Rust, Photon API compatible"
  homepage "https://github.com/marselnenaj/tachyon"
  version "0.2.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.6/tachyon-v0.2.6-aarch64-apple-darwin.tar.gz"
      sha256 "768921e1cd4acbb7d36251ad36ff50dceaf3c8cf7b10c4fc57781fe70dd6d3d4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.6/tachyon-v0.2.6-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c0defa3b6ffd84a3d96a3d4962299a2931eac841ea6847d4f5dde54db401b179"
    end
    on_intel do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.6/tachyon-v0.2.6-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fa324351899c1dbaf5c0541a3c43ecb6055b8cfec68d9af8dacc2a07586bad06"
    end
  end

  def install
    bin.install "tachyon"
  end

  test do
    assert_match "tachyon", shell_output("#{bin}/tachyon --help")
  end
end
