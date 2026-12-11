class Tachyon < Formula
  desc "Single-binary world geocoder in Rust, Photon API compatible"
  homepage "https://github.com/marselnenaj/tachyon"
  version "0.1.21"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.21/tachyon-v0.1.21-aarch64-apple-darwin.tar.gz"
      sha256 "53647078342be80318cf1656fe2ef7b3b409c954d59f6bfd0fda48896c4bbf31"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.21/tachyon-v0.1.21-aarch64-unknown-linux-musl.tar.gz"
      sha256 "138cf2c3d1f5dfcc098eb1fc8102f598c138c19305af08fb650a32b4f8d1f03a"
    end
    on_intel do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.21/tachyon-v0.1.21-x86_64-unknown-linux-musl.tar.gz"
      sha256 "de670f4402644dff8f08fcf476c0242977c09db2f708117e017eea837a155032"
    end
  end

  def install
    bin.install "tachyon"
  end

  test do
    assert_match "tachyon", shell_output("#{bin}/tachyon --help")
  end
end
