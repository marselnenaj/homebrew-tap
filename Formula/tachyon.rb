class Tachyon < Formula
  desc "Single-binary world geocoder in Rust, Photon API compatible"
  homepage "https://github.com/marselnenaj/tachyon"
  version "0.1.18"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.18/tachyon-v0.1.18-aarch64-apple-darwin.tar.gz"
      sha256 "6034303b707f67bc022c436f0b71cf422790c252490c97f0574c5d82b0805158"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.18/tachyon-v0.1.18-aarch64-unknown-linux-musl.tar.gz"
      sha256 "65ebd083970a0e4705ef7b89c3e5c2fce5784b3ab8e1b3ee8bd497690cebe2f3"
    end
    on_intel do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.18/tachyon-v0.1.18-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5cf8090069a84c39af72774018ef4e7cea5238cd325011dd09b38ac9bef83817"
    end
  end

  def install
    bin.install "tachyon"
  end

  test do
    assert_match "tachyon", shell_output("#{bin}/tachyon --help")
  end
end
