class Tachyon < Formula
  desc "Single-binary world geocoder in Rust, Photon API compatible"
  homepage "https://github.com/marselnenaj/tachyon"
  version "0.1.16"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.16/tachyon-v0.1.16-aarch64-apple-darwin.tar.gz"
      sha256 "c710050334aa55d0bbde97bf3d70a9df4489d2c81dff247c155c16cc889a1948"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.16/tachyon-v0.1.16-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c562465a3874120a48f02d18cf62a7d9fa481dc063d1cec4c1f3b8e40b5ea2ee"
    end
    on_intel do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.16/tachyon-v0.1.16-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0c3cbb549383c1db42339724a43ad3b2b3ee0f58cd8c27a3aa6813fd53686c68"
    end
  end

  def install
    bin.install "tachyon"
  end

  test do
    assert_match "tachyon", shell_output("#{bin}/tachyon --help")
  end
end
