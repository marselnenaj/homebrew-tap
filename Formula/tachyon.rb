class Tachyon < Formula
  desc "Single-binary world geocoder in Rust, Photon API compatible"
  homepage "https://github.com/marselnenaj/tachyon"
  version "0.1.12"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.12/tachyon-v0.1.12-aarch64-apple-darwin.tar.gz"
      sha256 "a0eea35082d6495b8abc9e0b3e24f4aa5c2bf48db9161dba5da878b5cd0a4776"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.12/tachyon-v0.1.12-aarch64-unknown-linux-musl.tar.gz"
      sha256 "018cb2d8dd25fda30b08beb77524bcf4ac0b2602324c544813aa64ebd30b671f"
    end
    on_intel do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.12/tachyon-v0.1.12-x86_64-unknown-linux-musl.tar.gz"
      sha256 "884cedeff5d47fb03084f8f225c961d8bdcfa61bcfd9fb733f1be38bec5abdeb"
    end
  end

  def install
    bin.install "tachyon"
  end

  test do
    assert_match "tachyon", shell_output("#{bin}/tachyon --help")
  end
end
