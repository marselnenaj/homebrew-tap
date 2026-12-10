class Tachyon < Formula
  desc "World geocoder in a single Rust binary (drop-in Photon API)"
  homepage "https://github.com/marselnenaj/tachyon"
  version "0.1.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.8/tachyon-v0.1.8-aarch64-apple-darwin.tar.gz"
      sha256 "0553d0ef260d7e3c3f89554ed74533367fd25c3fe903cb6cdff1250ca76086ef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.8/tachyon-v0.1.8-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7af97af5c055a326e5c97f8ba273f55b45a576c136800bd3154d80746348534c"
    end
    on_intel do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.8/tachyon-v0.1.8-x86_64-unknown-linux-musl.tar.gz"
      sha256 "312e02005e89689a75ed526fb0c1e81fcb4e5f31bc7456107da645de215a98c7"
    end
  end

  def install
    bin.install "tachyon"
  end

  test do
    output = shell_output("#{bin}/tachyon", 2)
    assert_match "tachyon build | serve | query", output
  end
end
