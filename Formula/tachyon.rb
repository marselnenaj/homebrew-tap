class Tachyon < Formula
  desc "Single-binary world geocoder in Rust, Photon API compatible"
  homepage "https://github.com/marselnenaj/tachyon"
  version "0.2.11"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.11/tachyon-v0.2.11-aarch64-apple-darwin.tar.gz"
      sha256 "f5bef455e3b42ffe7d278fb79dff60820fbaf8af57ffd1187a6608401a3c16ab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.11/tachyon-v0.2.11-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c13a5dc4b2ced6e14a967103e59adba98e20c82adca17604785f2a228c6934b3"
    end
    on_intel do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.2.11/tachyon-v0.2.11-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9dc03b68d3524d056e162e5320908d058b1179bb66e251902700b43d3ada9c04"
    end
  end

  def install
    bin.install "tachyon"
  end

  test do
    assert_match "tachyon", shell_output("#{bin}/tachyon --help")
  end
end
