class Tachyon < Formula
  desc "Single-binary world geocoder in Rust, Photon API compatible"
  homepage "https://github.com/marselnenaj/tachyon"
  version "0.2.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.10/tachyon-v0.2.10-aarch64-apple-darwin.tar.gz"
      sha256 "e7d6a1658733c47e89c97e84eae22192354aa219a67793a6f962b7706768cb5e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.10/tachyon-v0.2.10-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ce682869c75a4fa1a385fbdc336373ecebba003837abe465098615112587d448"
    end
    on_intel do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.10/tachyon-v0.2.10-x86_64-unknown-linux-musl.tar.gz"
      sha256 "017b9239c18ed31ccc2f1694bc919e003c04f825b853ca1634651f3b241b39aa"
    end
  end

  def install
    bin.install "tachyon"
  end

  test do
    assert_match "tachyon", shell_output("#{bin}/tachyon --help")
  end
end
