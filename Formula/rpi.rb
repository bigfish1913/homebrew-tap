# Homebrew formula for rpi.
#
# Not in homebrew-core: that requires notability (stars/forks) rpi does not have
# yet. It works today from a tap — publish this file as `Formula/rpi.rb` in a
# repo named `homebrew-tap` under the same owner, then:
#
#   brew tap bigfish1913/tap
#   brew install rpi
#
# Hashes below are for v1.0.1. See packaging/README.md for the refresh procedure.
class Rpi < Formula
  desc "Rust-native, library-first coding-agent runtime and terminal CLI"
  homepage "https://rpi.laofu.online/"
  version "1.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bigfish1913/pi-rust/releases/download/v1.0.1/rpi-v1.0.1-aarch64-apple-darwin.tar.gz"
      sha256 "8ad7ed83451e91df7439602367491b86ddeca639e2017e8a66407b42248d4138"
    end
    # Intel macOS prebuilt binaries are installed via scripts/install.sh.
    # This formula currently covers Apple silicon on macOS.
  end

  on_linux do
    on_arm do
      url "https://github.com/bigfish1913/pi-rust/releases/download/v1.0.1/rpi-v1.0.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "90910c0e961b7f51efa977700cbfa2d74561823060ccebb1ab5435b0b5b43a37"
    end
    on_intel do
      url "https://github.com/bigfish1913/pi-rust/releases/download/v1.0.1/rpi-v1.0.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f43fa792ce887b989ddef9e8f072086d11f11dfb6fca7323567b86e3c6d38e52"
    end
  end

  def install
    bin.install "rpi"
  end

  test do
    assert_match "rpi", shell_output("#{bin}/rpi --version")
  end
end
