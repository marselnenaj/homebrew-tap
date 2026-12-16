class Tachyon < Formula
  desc "Single-binary world geocoder in Rust, Photon API compatible"
  homepage "https://github.com/marselnenaj/tachyon"
  version "0.2.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.3/tachyon-v0.2.3-aarch64-apple-darwin.tar.gz"
      sha256 "18f3fa2e5b6d597f4335361fab0bcbaf4689c30cdc710dc1a0b98c39f14d1461"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.3/tachyon-v0.2.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c02e0c2b49eadb88c1a78e1b0171507639c954da32822acf8fb1390ab6bca871"
    end
    on_intel do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.3/tachyon-v0.2.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d934005b007ce3cf59933abea37dbddcf126b2a593daa94e050a1f18449e5e86"
    end
  end

  def install
    bin.install "tachyon"
  end

  test do
    assert_match "tachyon", shell_output("#{bin}/tachyon --help")
  end
end
