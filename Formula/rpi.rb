# Homebrew formula for rpi.
#
# Not in homebrew-core: that requires notability (stars/forks) rpi does not have
# yet. It works today from a tap — publish this file as `Formula/rpi.rb` in a
# repo named `homebrew-tap` under the same owner, then:
#
#   brew tap bigfish1913/tap
#   brew install rpi
#
# Hashes below are for v1.1.1. See packaging/README.md for the refresh procedure.
class Rpi < Formula
  desc "Rust-native, library-first coding-agent runtime and terminal CLI"
  homepage "https://rpi.laofu.online/"
  version "1.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bigfish1913/pi-rust/releases/download/v1.1.1/rpi-v1.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "a1432b363370d7b982492ff42f4614f5f736ae35840a8dd343e1ed85dc3939e6"
    end
    # Intel macOS prebuilt binaries are installed via scripts/install.sh.
    # This formula currently covers Apple silicon on macOS.
  end

  on_linux do
    on_arm do
      url "https://github.com/bigfish1913/pi-rust/releases/download/v1.1.1/rpi-v1.1.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "56f49e4f7046511360ec05d0c14afa52e2f48ba56936980997ad2840891646ac"
    end
    on_intel do
      url "https://github.com/bigfish1913/pi-rust/releases/download/v1.1.1/rpi-v1.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6ffbcf1d700499687f02ccced4dcf6cd498e76897d7b9b97a61417810608ff25"
    end
  end

  def install
    bin.install "rpi"
  end

  test do
    assert_match "rpi", shell_output("#{bin}/rpi --version")
  end
end
