class Tachyon < Formula
  desc "Single-binary world geocoder in Rust, Photon API compatible"
  homepage "https://github.com/marselnenaj/tachyon"
  version "0.2.16"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.16/tachyon-v0.2.16-aarch64-apple-darwin.tar.gz"
      sha256 "17ee24bee2297e46982397a98df6cbc7744cad7a06f04b620c0fa416b3220a24"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.16/tachyon-v0.2.16-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2b532c2564f8a555f5d92a9cdda36af0f9321876903d61576ee893dedda315fe"
    end
    on_intel do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.16/tachyon-v0.2.16-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a7c66f938c327abcfee7e7686411f98861fa4ba1b626d1bc29b71eb8d727289e"
    end
  end

  def install
    bin.install "tachyon"
  end

  test do
    assert_match "tachyon", shell_output("#{bin}/tachyon --help")
  end
end
