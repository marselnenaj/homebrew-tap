class Tachyon < Formula
  desc "Single-binary world geocoder in Rust, Photon API compatible"
  homepage "https://github.com/marselnenaj/tachyon"
  version "0.2.14"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.14/tachyon-v0.2.14-aarch64-apple-darwin.tar.gz"
      sha256 "20c09d845583e5251e1023f316159d77949e100a6f762073c64f60e018c1a20b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.14/tachyon-v0.2.14-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b3d142bd4e1617a93d6b44ad301d9cd4a0b6b55e018277443ce64af27c2cb6af"
    end
    on_intel do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.14/tachyon-v0.2.14-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f5bda2db9e897497baaf7168c6a04dbd416d9b27b6562509161322e180a6ced4"
    end
  end

  def install
    bin.install "tachyon"
  end

  test do
    assert_match "tachyon", shell_output("#{bin}/tachyon --help")
  end
end
