class Tachyon < Formula
  desc "Single-binary world geocoder in Rust, Photon API compatible"
  homepage "https://github.com/marselnenaj/tachyon"
  version "0.2.15"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.15/tachyon-v0.2.15-aarch64-apple-darwin.tar.gz"
      sha256 "92ddb0f8492e21071ef8a8a0ac6109c1242fd3281cd97d1e6bf49cd14bdfee2d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.15/tachyon-v0.2.15-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ebc2d7bd8d5d18a5785e5e808341bc733ab6ae4c276a4704d12be9c90db58243"
    end
    on_intel do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.15/tachyon-v0.2.15-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4d06eea34fa3faeb0045b3d381b241157dc3c7c1f64bb82fb8ced5d5a4e8acb8"
    end
  end

  def install
    bin.install "tachyon"
  end

  test do
    assert_match "tachyon", shell_output("#{bin}/tachyon --help")
  end
end
