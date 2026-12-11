class Tachyon < Formula
  desc "Single-binary world geocoder in Rust, Photon API compatible"
  homepage "https://github.com/marselnenaj/tachyon"
  version "0.1.23"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.23/tachyon-v0.1.23-aarch64-apple-darwin.tar.gz"
      sha256 "14afe3e0d631670c48f6e38044fdebd389b5b000e1a6c93a983bc1322b0f6a32"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.23/tachyon-v0.1.23-aarch64-unknown-linux-musl.tar.gz"
      sha256 "78d7194cf80f0c5f4c7b72205a2357d0c38f1513f7f4ca67336fa5aacd1682e6"
    end
    on_intel do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.23/tachyon-v0.1.23-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fb904bcf42761460b0c3a464d98d36774e688f4ffb3cd04b4e1d2672cfcd5a3a"
    end
  end

  def install
    bin.install "tachyon"
  end

  test do
    assert_match "tachyon", shell_output("#{bin}/tachyon --help")
  end
end
