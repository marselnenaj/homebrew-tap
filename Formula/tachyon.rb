class Tachyon < Formula
  desc "Single-binary world geocoder in Rust, Photon API compatible"
  homepage "https://github.com/marselnenaj/tachyon"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.0/tachyon-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "4384681c220cd736184e6a13e0f8c9f313de5fab19ebba384e23e1c7fe213689"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.0/tachyon-v0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "468e5fc682d3bbbab5a71d0972612a4d5853c4eda0c0eeafc82e59c43513acac"
    end
    on_intel do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.0/tachyon-v0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7a0edadc91d6dd239346543d8edeb31f90a4a267680d9546a469ebe233f4a020"
    end
  end

  def install
    bin.install "tachyon"
  end

  test do
    assert_match "tachyon", shell_output("#{bin}/tachyon --help")
  end
end
