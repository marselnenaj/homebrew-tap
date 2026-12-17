class Tachyon < Formula
  desc "Single-binary world geocoder in Rust, Photon API compatible"
  homepage "https://github.com/marselnenaj/tachyon"
  version "0.2.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.7/tachyon-v0.2.7-aarch64-apple-darwin.tar.gz"
      sha256 "60397902c64903a5938c3e6f5f1e01edefb28e3cabcab5e164ebdf9230301a3a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.7/tachyon-v0.2.7-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4a8313ec0c8feba545e98d868e7e87f328f3f80e4b318cdf563b6f51644f97e1"
    end
    on_intel do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.7/tachyon-v0.2.7-x86_64-unknown-linux-musl.tar.gz"
      sha256 "519fdff6d836d67e0f96847f0efd16df8268f353d204985a92598805f07f8522"
    end
  end

  def install
    bin.install "tachyon"
  end

  test do
    assert_match "tachyon", shell_output("#{bin}/tachyon --help")
  end
end
