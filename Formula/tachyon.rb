class Tachyon < Formula
  desc "Single-binary world geocoder in Rust, Photon API compatible"
  homepage "https://github.com/marselnenaj/tachyon"
  version "0.2.4"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.4/tachyon-v0.2.4-aarch64-apple-darwin.tar.gz"
      sha256 "a398bee5b1b24dcd6923fc190438897b35ad493f0876ea54731113522734dddb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.4/tachyon-v0.2.4-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f89af4cd97821aeae8e83005d0585a0c014599a2432078d39b472c33c4bb884b"
    end
    on_intel do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.4/tachyon-v0.2.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "00b2bbe51c89d9bc962f0a32372fbd6c0becc09760872b4f51e14eaf18f1ff02"
    end
  end

  def install
    bin.install "tachyon"
  end

  test do
    assert_match "tachyon build", shell_output("#{bin}/tachyon --help", 2)

    (testpath/"places.csv").write <<~CSV
      name,lat,lon
      Vienna,48.2082,16.3738
    CSV
    out = testpath/"shards"
    out.mkpath

    system bin/"tachyon", "build", "--txt", testpath/"places.csv", "--cc", "at", "--out", out
    assert_match "1 entries", shell_output("#{bin}/tachyon info --data #{out}")
    assert_match "Vienna", shell_output("#{bin}/tachyon query --data #{out} Vienna")
  end
end
