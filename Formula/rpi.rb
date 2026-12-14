# Homebrew formula for rpi.
#
# Not in homebrew-core: that requires notability (stars/forks) rpi does not have
# yet. It works today from a tap — publish this file as `Formula/rpi.rb` in a
# repo named `homebrew-tap` under the same owner, then:
#
#   brew tap bigfish1913/tap
#   brew install rpi
#
# Hashes below are for v1.2.1. See packaging/README.md for the refresh procedure.
class Rpi < Formula
  desc "Rust-native, library-first coding-agent runtime and terminal CLI"
  homepage "https://rpi.laofu.online/"
  version "1.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bigfish1913/pi-rust/releases/download/v1.2.1/rpi-v1.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "de11beceff33663b8787e59bd9e3484118480cf149c3d38aa903ee928dedead6"
    end
    # Intel macOS prebuilt binaries are installed via scripts/install.sh.
    # This formula currently covers Apple silicon on macOS.
  end

  on_linux do
    on_arm do
      url "https://github.com/bigfish1913/pi-rust/releases/download/v1.2.1/rpi-v1.2.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e65352c4625a062ca981f89c493632fbadc6da4981c89d0470e8b3e586709457"
    end
    on_intel do
      url "https://github.com/bigfish1913/pi-rust/releases/download/v1.2.1/rpi-v1.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7553b212a4c694bf58c92a06acf4d17f28aa7f4ccb48f6ef037d395299c2c60f"
    end
  end

  def install
    bin.install "rpi"
  end

  test do
    assert_match "rpi", shell_output("#{bin}/rpi --version")
  end
end
