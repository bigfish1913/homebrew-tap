# Homebrew formula for rpi.
#
# Not in homebrew-core: that requires notability (stars/forks) rpi does not have
# yet. It works today from a tap — publish this file as `Formula/rpi.rb` in a
# repo named `homebrew-tap` under the same owner, then:
#
#   brew tap bigfish1913/tap
#   brew install rpi
#
# Hashes below are for v0.36.1. See packaging/README.md for the refresh procedure.
class Rpi < Formula
  desc "Rust-native, library-first coding-agent runtime and terminal CLI"
  homepage "https://rpi.laofu.online/"
  version "0.36.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bigfish1913/pi-rust/releases/download/v0.36.1/rpi-v0.36.1-aarch64-apple-darwin.tar.gz"
      sha256 "0766895eba93c0f3391cf5c719b27116075b7744fca5e39f8e668e4c7ef3c550"
    end
    # Intel macOS prebuilt binaries are installed via scripts/install.sh.
    # This formula currently covers Apple silicon on macOS.
  end

  on_linux do
    on_arm do
      url "https://github.com/bigfish1913/pi-rust/releases/download/v0.36.1/rpi-v0.36.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "24098c4dcea658c24d5398092306bf9c787286aff67b40a4580b1c5584aab7a8"
    end
    on_intel do
      url "https://github.com/bigfish1913/pi-rust/releases/download/v0.36.1/rpi-v0.36.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "14fd90ff5360a1a7d349d6da6a0c8e5ef593ef87695470906e8cb35305217d86"
    end
  end

  def install
    bin.install "rpi"
  end

  test do
    assert_match "rpi", shell_output("#{bin}/rpi --version")
  end
end
