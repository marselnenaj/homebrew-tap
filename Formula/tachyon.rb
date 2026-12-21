class Tachyon < Formula
  desc "Single-binary world geocoder in Rust, Photon API compatible"
  homepage "https://github.com/marselnenaj/tachyon"
  version "0.2.18"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.18/tachyon-v0.2.18-aarch64-apple-darwin.tar.gz"
      sha256 "50a4c473ab01a5674ab1ec2caca835fcedfdbc83f8003bbe46cc0bf8ab42e316"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.18/tachyon-v0.2.18-aarch64-unknown-linux-musl.tar.gz"
      sha256 "93e2c775b687df2e3d0cc508f2909c7e38cb9c6ded1edb75729213576fb8bc2b"
    end
    on_intel do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.18/tachyon-v0.2.18-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c894c7640467c2e32afcefcc4f4d7ce0a9ebb9a4b3b74faec77f9b17ff2edf03"
    end
  end

  def install
    bin.install "tachyon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tachyon --version")
  end
end
