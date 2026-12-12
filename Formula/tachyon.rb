class Tachyon < Formula
  desc "Single-binary world geocoder in Rust, Photon API compatible"
  homepage "https://github.com/marselnenaj/tachyon"
  version "0.1.28"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.28/tachyon-v0.1.28-aarch64-apple-darwin.tar.gz"
      sha256 "af75dbe5ab4c7c8acabaa69997668af17dff3ca16b293325b1d010dd35ef8d6d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.28/tachyon-v0.1.28-aarch64-unknown-linux-musl.tar.gz"
      sha256 "38aa14f1f116e101c99e3848fd2dec52094d860293fbcaafbb70fe17ab8770a9"
    end
    on_intel do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.28/tachyon-v0.1.28-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b9b56bb0a272da07eac1a3433a1ada30d5738de9b5b25201ea651a4cf904b5b2"
    end
  end

  def install
    bin.install "tachyon"
  end

  test do
    assert_match "tachyon", shell_output("#{bin}/tachyon --help")
  end
end
