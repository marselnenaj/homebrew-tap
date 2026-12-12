class Tachyon < Formula
  desc "Single-binary world geocoder in Rust, Photon API compatible"
  homepage "https://github.com/marselnenaj/tachyon"
  version "0.1.29"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.29/tachyon-v0.1.29-aarch64-apple-darwin.tar.gz"
      sha256 "f8386e62138be367caa20c08834676a01e43bbb35062ce6c8965b78739f87194"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.29/tachyon-v0.1.29-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fd2d71a65bedc8bb70cfcb1ae3eeefdf0c58d8c25e6f6d7f1b29259ce1c62d22"
    end
    on_intel do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.29/tachyon-v0.1.29-x86_64-unknown-linux-musl.tar.gz"
      sha256 "07c1e9226ad70c2423044d650d74e7d8411072c7880e2a5d3624c42035feed72"
    end
  end

  def install
    bin.install "tachyon"
  end

  test do
    assert_match "tachyon", shell_output("#{bin}/tachyon --help")
  end
end
