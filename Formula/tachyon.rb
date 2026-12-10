class Tachyon < Formula
  desc "Single-binary world geocoder in Rust, Photon API compatible"
  homepage "https://github.com/marselnenaj/tachyon"
  version "0.1.15"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.15/tachyon-v0.1.15-aarch64-apple-darwin.tar.gz"
      sha256 "d82b38a8a51292e0c8d6596ef7bb9115d43d6e7d324b4fe839b4f84669893322"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.15/tachyon-v0.1.15-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c64ee7b7d95d94115c027930b0619356ef6e31525811f945492c4fb742bc177a"
    end
    on_intel do
      url "https://github.com/marselnenaj/tachyon/releases/download/v0.1.15/tachyon-v0.1.15-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ca0f914476b68e9d94067fdc823f52201c8acb152663661e8f5107acbee8eb1b"
    end
  end

  def install
    bin.install "tachyon"
  end

  test do
    assert_match "tachyon", shell_output("#{bin}/tachyon --help")
  end
end
