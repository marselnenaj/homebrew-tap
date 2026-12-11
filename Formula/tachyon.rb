class Tachyon < Formula
  desc "Single-binary world geocoder in Rust, Photon API compatible"
  homepage "https://github.com/marselnenaj/tachyon"
  version "0.1.17"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.17/tachyon-v0.1.17-aarch64-apple-darwin.tar.gz"
      sha256 "d6bbafa2a76c39aa42eb382179890776ccd9d696965dc566b2310bfd975375fc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.17/tachyon-v0.1.17-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f24acbe316ed246dd73aea629b88d685fc107dda272835b0ab5f6ddce91bb46d"
    end
    on_intel do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.17/tachyon-v0.1.17-x86_64-unknown-linux-musl.tar.gz"
      sha256 "96282bb24821a4f2b7147243c5466a289296522a0bc8ec91341f10e7b6c5dec9"
    end
  end

  def install
    bin.install "tachyon"
  end

  test do
    assert_match "tachyon", shell_output("#{bin}/tachyon --help")
  end
end
