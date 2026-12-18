class Tachyon < Formula
  desc "Single-binary world geocoder in Rust, Photon API compatible"
  homepage "https://github.com/marselnenaj/tachyon"
  version "0.2.13"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.13/tachyon-v0.2.13-aarch64-apple-darwin.tar.gz"
      sha256 "c0a19bb9f25848b2cee1da1e87e6c62a35aa18165d6e8d325b3e0ec87cdf7717"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.13/tachyon-v0.2.13-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4cbde9df4eaed77f34d001dc63b2d51ca7df995d0d43908ab09f0e18c292c6ed"
    end
    on_intel do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.13/tachyon-v0.2.13-x86_64-unknown-linux-musl.tar.gz"
      sha256 "59a2bb8a75dbd7d9249bdf746bad5c8a894103b17a0416d833effb21755ff493"
    end
  end

  def install
    bin.install "tachyon"
  end

  test do
    assert_match "tachyon", shell_output("#{bin}/tachyon --help")
  end
end
