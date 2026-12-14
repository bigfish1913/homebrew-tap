# Homebrew formula for rpi.
#
# Not in homebrew-core: that requires notability (stars/forks) rpi does not have
# yet. It works today from a tap — publish this file as `Formula/rpi.rb` in a
# repo named `homebrew-tap` under the same owner, then:
#
#   brew tap bigfish1913/tap
#   brew install rpi
#
# Hashes below are for v1.2.0. See packaging/README.md for the refresh procedure.
class Rpi < Formula
  desc "Rust-native, library-first coding-agent runtime and terminal CLI"
  homepage "https://rpi.laofu.online/"
  version "1.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bigfish1913/pi-rust/releases/download/v1.2.0/rpi-v1.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "dd6df262e58b2c96203275e0087c107ad496c391512b5c146937c5d058cec32f"
    end
    # Intel macOS prebuilt binaries are installed via scripts/install.sh.
    # This formula currently covers Apple silicon on macOS.
  end

  on_linux do
    on_arm do
      url "https://github.com/bigfish1913/pi-rust/releases/download/v1.2.0/rpi-v1.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "141ee0afb434e3e7dfbeeaf8e03aa5dac327fbd2d33b2962b8321d6133711f26"
    end
    on_intel do
      url "https://github.com/bigfish1913/pi-rust/releases/download/v1.2.0/rpi-v1.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b8fca0642b30fe68ceee40b866390bd3a38ce3ce8c1dc01500bb04df107e236e"
    end
  end

  def install
    bin.install "rpi"
  end

  test do
    assert_match "rpi", shell_output("#{bin}/rpi --version")
  end
end
