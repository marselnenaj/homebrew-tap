class Tachyon < Formula
  desc "Single-binary world geocoder in Rust, Photon API compatible"
  homepage "https://github.com/marselnenaj/tachyon"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.5/tachyon-v0.2.5-aarch64-apple-darwin.tar.gz"
      sha256 "c3565f9a420a03640e09b706536ef11053151244c90d182a8c1aae05df6bd6b9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.5/tachyon-v0.2.5-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8c05eb7f7bfc7b3c07ba64a44436ef9c7b7fa77d649262fdc9f78bd35a6670b9"
    end
    on_intel do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.5/tachyon-v0.2.5-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4a812a33175b906dc4f3333eb546f03bffde01af28cda0775c054243354fe812"
    end
  end

  def install
    bin.install "tachyon"
  end

  test do
    assert_match "tachyon build", shell_output("#{bin}/tachyon --help 2>&1", 2)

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
