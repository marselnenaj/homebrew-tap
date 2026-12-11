class Tachyon < Formula
  desc "Single-binary world geocoder in Rust, Photon API compatible"
  homepage "https://github.com/marselnenaj/tachyon"
  version "0.1.22"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.22/tachyon-v0.1.22-aarch64-apple-darwin.tar.gz"
      sha256 "1526b6ea6043a76c64041aeecb50dfca8178d85da67dc891e712afec5a5327f1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.22/tachyon-v0.1.22-aarch64-unknown-linux-musl.tar.gz"
      sha256 "490adabdfa6b1c5968e841ece9bb632872b787059095ef891eff303311fe2871"
    end
    on_intel do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.22/tachyon-v0.1.22-x86_64-unknown-linux-musl.tar.gz"
      sha256 "794a12b151ff834e4012a921788f452744c77257b0b1b655f67633e5d699b263"
    end
  end

  def install
    bin.install "tachyon"
  end

  test do
    assert_match "tachyon", shell_output("#{bin}/tachyon --help")
  end
end
