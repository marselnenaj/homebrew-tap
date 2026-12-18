class Tachyon < Formula
  desc "Single-binary world geocoder in Rust, Photon API compatible"
  homepage "https://github.com/marselnenaj/tachyon"
  version "0.2.12"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.12/tachyon-v0.2.12-aarch64-apple-darwin.tar.gz"
      sha256 "d4e6a86bf68bc0d913e4fe84a69b9768f88c321ec6abeab553ea7da2e90d962e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.12/tachyon-v0.2.12-aarch64-unknown-linux-musl.tar.gz"
      sha256 "45f30b9347a4ba6aa23a840be9292872466f6bead7c53c61aacdca1e6af0dc02"
    end
    on_intel do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.12/tachyon-v0.2.12-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6fee7b4233706a55fedb3d2dbb5cff6be2a2efd736b2a84e67f9939c6819a2ac"
    end
  end

  def install
    bin.install "tachyon"
  end

  test do
    assert_match "tachyon", shell_output("#{bin}/tachyon --help")
  end
end
