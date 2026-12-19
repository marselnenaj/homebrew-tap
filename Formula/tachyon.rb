class Tachyon < Formula
  desc "Single-binary world geocoder in Rust, Photon API compatible"
  homepage "https://github.com/marselnenaj/tachyon"
  version "0.2.17"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.17/tachyon-v0.2.17-aarch64-apple-darwin.tar.gz"
      sha256 "1b2307aa004b153723b9bc639aad8113af564dcdd982662c53f03a753004619d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.17/tachyon-v0.2.17-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5c2e2d4408c7ac52bb6ae61276970969ea62d108a08f9f4cefe4a83ecd8cc944"
    end
    on_intel do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.17/tachyon-v0.2.17-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9715d73fddda9033192bc7a1c9d81caa5689c4ec47e2c7cba8ad66f06ddb9b49"
    end
  end

  def install
    bin.install "tachyon"
  end

  test do
    assert_match "tachyon", shell_output("#{bin}/tachyon --help")
  end
end
