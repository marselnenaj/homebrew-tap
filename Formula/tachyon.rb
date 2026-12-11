class Tachyon < Formula
  desc "Single-binary world geocoder in Rust, Photon API compatible"
  homepage "https://github.com/marselnenaj/tachyon"
  version "0.1.27"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.27/tachyon-v0.1.27-aarch64-apple-darwin.tar.gz"
      sha256 "c05c3135bf7fecabf4e4e9bb23ce29a329a06c77a39fadde8672acacaf3d67cf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.27/tachyon-v0.1.27-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c978ecfa19783a5a8eb23a441a7d33ba4df14a03f0c52ffd8e622201b1795103"
    end
    on_intel do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.27/tachyon-v0.1.27-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8046498da4170a3db278cbd7a7ac4b50056275330655bf10c636c9552917590a"
    end
  end

  def install
    bin.install "tachyon"
  end

  test do
    assert_match "tachyon", shell_output("#{bin}/tachyon --help")
  end
end
