class Tachyon < Formula
  desc "Single-binary world geocoder in Rust, Photon API compatible"
  homepage "https://github.com/marselnenaj/tachyon"
  version "0.1.11"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.11/tachyon-v0.1.11-aarch64-apple-darwin.tar.gz"
      sha256 "4d3dac8df278ff5efdb380b5abfed04187dcc666d982f3d93a28b544444ea737"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.11/tachyon-v0.1.11-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5b0d3da9a75849fe60c14eaa4e0555ed5e5a5ffeee4bbb241cd133abbd804f16"
    end
    on_intel do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.11/tachyon-v0.1.11-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6729a09b749ea6e54bee15875ed478c67fb5192ddd728433013adbe6e5f5c299"
    end
  end

  def install
    bin.install "tachyon"
  end

  test do
    assert_match "tachyon", shell_output("#{bin}/tachyon --help")
  end
end
