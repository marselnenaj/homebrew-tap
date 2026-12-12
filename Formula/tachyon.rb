class Tachyon < Formula
  desc "Single-binary world geocoder in Rust, Photon API compatible"
  homepage "https://github.com/marselnenaj/tachyon"
  version "0.1.30"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.30/tachyon-v0.1.30-aarch64-apple-darwin.tar.gz"
      sha256 "f9eef90e14f762d90b94285d0f081a249d896f6ea3d619c07514c204ebae4af8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.30/tachyon-v0.1.30-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8c76cf2298294c71770c0c69a1e3cb16afe7e17104573be5c8fcc2c44c437851"
    end
    on_intel do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.30/tachyon-v0.1.30-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b0b735f20fd491225f40642f6f3fda89a2438e2f4fc27a55a2a2b8bba16d9138"
    end
  end

  def install
    bin.install "tachyon"
  end

  test do
    assert_match "tachyon", shell_output("#{bin}/tachyon --help")
  end
end
