class Tachyon < Formula
  desc "Single-binary world geocoder in Rust, Photon API compatible"
  homepage "https://github.com/marselnenaj/tachyon"
  version "0.1.19"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.19/tachyon-v0.1.19-aarch64-apple-darwin.tar.gz"
      sha256 "1400ac36b5e94c164b0f58bf8bcfd1ad8506a3979bc9fc514a44a330696b00a1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.19/tachyon-v0.1.19-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2b21a3b7a1904a6c70f18806a10acc1035905cb0a33976fab64f71ba518bb461"
    end
    on_intel do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.19/tachyon-v0.1.19-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d35dd0828e73efc387aa2d68158062d1ab65d49449503bb2474fd5535c6fbdd0"
    end
  end

  def install
    bin.install "tachyon"
  end

  test do
    assert_match "tachyon", shell_output("#{bin}/tachyon --help")
  end
end
