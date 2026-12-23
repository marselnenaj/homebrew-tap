class Tachyon < Formula
  desc "Single-binary world geocoder in Rust, Photon API compatible"
  homepage "https://github.com/marselnenaj/tachyon"
  version "0.2.19"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.19/tachyon-v0.2.19-aarch64-apple-darwin.tar.gz"
      sha256 "b86e3b692be0f716d68e8d11e79605f134a341244d007ca3e89f243ec22073c0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.19/tachyon-v0.2.19-aarch64-unknown-linux-musl.tar.gz"
      sha256 "906241a0cd64f845a4ce29e3e30a43676b86b88e8491258eff35706ec3fa3311"
    end
    on_intel do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.19/tachyon-v0.2.19-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3401702ce41a8d9d4c72e29df6b39b62c4393f92fa502dbcd4c4942e8d186ede"
    end
  end

  def install
    bin.install "tachyon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tachyon --version")
  end
end
