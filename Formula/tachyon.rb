class Tachyon < Formula
  desc "Single-binary world geocoder in Rust, Photon API compatible"
  homepage "https://github.com/marselnenaj/tachyon"
  version "0.1.14"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.14/tachyon-v0.1.14-aarch64-apple-darwin.tar.gz"
      sha256 "44e0cd0d99fed07dfc263d03b07de6bd8285b5199b61282ec6c5724074d8b239"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.14/tachyon-v0.1.14-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6aa32434a365da08134eff26073bd805b37b183abbca59c7361426414f508724"
    end
    on_intel do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.14/tachyon-v0.1.14-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b10a6e3fb1b31a33882e82be63bc683d128a3b460ff1a7635dc8eb322334e923"
    end
  end

  def install
    bin.install "tachyon"
  end

  test do
    assert_match "tachyon", shell_output("#{bin}/tachyon --help")
  end
end
