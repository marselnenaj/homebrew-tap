class Tachyon < Formula
  desc "Single-binary world geocoder in Rust, Photon API compatible"
  homepage "https://github.com/marselnenaj/tachyon"
  version "0.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.2/tachyon-v0.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "d56e2cd3f568cbc193e52c5bfc1bc3a949b498f776043005c2257450564c14d3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.2/tachyon-v0.2.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a3afd3a64743a2f000236ff908d40d9b15ffd0b5ec00ae7347e61e88011e89ba"
    end
    on_intel do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.2/tachyon-v0.2.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "07e6922ec44a457c71ad1db3e598cc9ae10e7b7f794249da0ab57361096b9cd4"
    end
  end

  def install
    bin.install "tachyon"
  end

  test do
    assert_match "tachyon", shell_output("#{bin}/tachyon --help")
  end
end
