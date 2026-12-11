class Tachyon < Formula
  desc "Single-binary world geocoder in Rust, Photon API compatible"
  homepage "https://github.com/marselnenaj/tachyon"
  version "0.1.20"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.20/tachyon-v0.1.20-aarch64-apple-darwin.tar.gz"
      sha256 "03cd4a877e3b71aca541596ccc4e8ab907b802b3260af6f46414166bc1334bf1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.20/tachyon-v0.1.20-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a8d21e18f7a9986d923570cd1cc050d7da9434e0349fcc53ba9a85ea1c2a60e2"
    end
    on_intel do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.20/tachyon-v0.1.20-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bcf6f248c41ab4b7e616d9994038759b6aa2868b8546378259180ffb21aefadd"
    end
  end

  def install
    bin.install "tachyon"
  end

  test do
    assert_match "tachyon", shell_output("#{bin}/tachyon --help")
  end
end
