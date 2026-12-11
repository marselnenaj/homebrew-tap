class Tachyon < Formula
  desc "Single-binary world geocoder in Rust, Photon API compatible"
  homepage "https://github.com/marselnenaj/tachyon"
  version "0.1.26"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.26/tachyon-v0.1.26-aarch64-apple-darwin.tar.gz"
      sha256 "c726d216fff420733cdcdbc4a52cdfbafda9aefd94da400d690b67ca235f241a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.26/tachyon-v0.1.26-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2e6b8a62de220d8aeb39490c829a917d9da45bc6e569a58df863ec42cd2a0172"
    end
    on_intel do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.26/tachyon-v0.1.26-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8786c0aff602678542c2ff7299a363f7e2b30e00a523b38121f299b46eb652a1"
    end
  end

  def install
    bin.install "tachyon"
  end

  test do
    assert_match "tachyon", shell_output("#{bin}/tachyon --help")
  end
end
