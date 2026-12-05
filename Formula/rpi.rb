# Homebrew formula for rpi.
#
# Not in homebrew-core: that requires notability (stars/forks) rpi does not have
# yet. It works today from a tap — publish this file as `Formula/rpi.rb` in a
# repo named `homebrew-tap` under the same owner, then:
#
#   brew tap bigfish1913/tap
#   brew install rpi
#
# Hashes below are for v1.0.0. See packaging/README.md for the refresh procedure.
class Rpi < Formula
  desc "Rust-native, library-first coding-agent runtime and terminal CLI"
  homepage "https://rpi.laofu.online/"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bigfish1913/pi-rust/releases/download/v1.0.0/rpi-v1.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "2aebafbbebc02b44ef96d9a644f7f6c1bdfc7db107f16a96f3469230950fc7ba"
    end
    # Intel macOS prebuilt binaries are installed via scripts/install.sh.
    # This formula currently covers Apple silicon on macOS.
  end

  on_linux do
    on_arm do
      url "https://github.com/bigfish1913/pi-rust/releases/download/v1.0.0/rpi-v1.0.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "aa95024725d8cf864e5adef927487f87a48a1e3282a72d590ec73e449134738f"
    end
    on_intel do
      url "https://github.com/bigfish1913/pi-rust/releases/download/v1.0.0/rpi-v1.0.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "772555376d275c47a475fb0be41aef2e7b727bc3e16b2f73e070978b95e52a61"
    end
  end

  def install
    bin.install "rpi"
  end

  test do
    assert_match "rpi", shell_output("#{bin}/rpi --version")
  end
end
