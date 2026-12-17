class Tachyon < Formula
  desc "Single-binary world geocoder in Rust, Photon API compatible"
  homepage "https://github.com/marselnenaj/tachyon"
  version "0.2.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.8/tachyon-v0.2.8-aarch64-apple-darwin.tar.gz"
      sha256 "b8b06093554f6cc7d7f9e4cbd80eaa015fc3e6517c41579f552303f7e5e54e0a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.8/tachyon-v0.2.8-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8fcf24ff853676384194f2cf8a6fbaec306b572f351817ca802f0e8364015444"
    end
    on_intel do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.8/tachyon-v0.2.8-x86_64-unknown-linux-musl.tar.gz"
      sha256 "29e419c58b19d5ec91a22f277d633ff97bb02cc268292d56a784878c27594bbf"
    end
  end

  def install
    bin.install "tachyon"
  end

  test do
    assert_match "tachyon", shell_output("#{bin}/tachyon --help")
  end
end
