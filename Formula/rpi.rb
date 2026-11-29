# Homebrew formula for rpi.
#
# Not in homebrew-core: that requires notability (stars/forks) rpi does not have
# yet. It works today from a tap — publish this file as `Formula/rpi.rb` in a
# repo named `homebrew-tap` under the same owner, then:
#
#   brew tap bigfish1913/tap
#   brew install rpi
#
# Hashes below are for v0.34.0. See packaging/README.md for the refresh procedure.
class Rpi < Formula
  desc "Rust-native, library-first coding-agent runtime and terminal CLI"
  homepage "https://rpi.laofu.online/"
  version "0.34.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bigfish1913/pi-rust/releases/download/v0.34.0/rpi-v0.34.0-aarch64-apple-darwin.tar.gz"
      sha256 "61e2c9e39117cd09e51ea6c74b10605ae9a073731749dfee3ab22c837f99bf0a"
    end
    # Intel macOS prebuilt binaries are installed via scripts/install.sh.
    # This formula currently covers Apple silicon on macOS.
  end

  on_linux do
    on_arm do
      url "https://github.com/bigfish1913/pi-rust/releases/download/v0.34.0/rpi-v0.34.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "74e334edcb739860348bfc6d8a4e16cc08b786380caf225162e40138acb9e389"
    end
    on_intel do
      url "https://github.com/bigfish1913/pi-rust/releases/download/v0.34.0/rpi-v0.34.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d981d2c2cda2e92547b473368a0cd86e8536aebfe5b9b545175003953f03f022"
    end
  end

  def install
    bin.install "rpi"
  end

  test do
    assert_match "rpi", shell_output("#{bin}/rpi --version")
  end
end
