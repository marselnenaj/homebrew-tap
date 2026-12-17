class Tachyon < Formula
  desc "Single-binary world geocoder in Rust, Photon API compatible"
  homepage "https://github.com/marselnenaj/tachyon"
  version "0.2.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.9/tachyon-v0.2.9-aarch64-apple-darwin.tar.gz"
      sha256 "bb9e570545712e6eed2e04a3b59c484d6e9b7be06bc6823732f43db99a18a54c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.9/tachyon-v0.2.9-aarch64-unknown-linux-musl.tar.gz"
      sha256 "18939d30b50a57f7fe6944570e2b7605b1c6fe7bd9158bc5328976929100fc83"
    end
    on_intel do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.9/tachyon-v0.2.9-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b2161f8375d36a9d0978132d2562c56c02ac4f689294d320897d9c85b7f59b5f"
    end
  end

  def install
    bin.install "tachyon"
  end

  test do
    assert_match "tachyon", shell_output("#{bin}/tachyon --help")
  end
end
