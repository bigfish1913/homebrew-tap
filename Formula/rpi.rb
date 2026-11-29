# Homebrew formula for rpi.
#
# Not in homebrew-core: that requires notability (stars/forks) rpi does not have
# yet. It works today from a tap — publish this file as `Formula/rpi.rb` in a
# repo named `homebrew-tap` under the same owner, then:
#
#   brew tap bigfish1913/tap
#   brew install rpi
#
# Hashes below are for v0.33.0. See packaging/README.md for the refresh procedure.
class Rpi < Formula
  desc "Rust-native, library-first coding-agent runtime and terminal CLI"
  homepage "https://rpi.laofu.online/"
  version "0.33.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bigfish1913/pi-rust/releases/download/v0.33.0/rpi-v0.33.0-aarch64-apple-darwin.tar.gz"
      sha256 "3ec2d12b1fb94a0787ee04ca698efa369f36bbfbe5539702a40cff08b967184c"
    end
    # Intel macOS prebuilt binaries are installed via scripts/install.sh.
    # This formula currently covers Apple silicon on macOS.
  end

  on_linux do
    on_arm do
      url "https://github.com/bigfish1913/pi-rust/releases/download/v0.33.0/rpi-v0.33.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7dcafeb1225b493df10fc2a40a6752c833c0764158daa7058e8f3e98c229996c"
    end
    on_intel do
      url "https://github.com/bigfish1913/pi-rust/releases/download/v0.33.0/rpi-v0.33.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "abb7a3bfe4daa9fd3cb906e50120c8afd9cdca978a29b52a713c8c0e05a111a1"
    end
  end

  def install
    bin.install "rpi"
  end

  test do
    assert_match "rpi", shell_output("#{bin}/rpi --version")
  end
end
