# Homebrew formula for rpi.
#
# Not in homebrew-core: that requires notability (stars/forks) rpi does not have
# yet. It works today from a tap — publish this file as `Formula/rpi.rb` in a
# repo named `homebrew-tap` under the same owner, then:
#
#   brew tap bigfish1913/tap
#   brew install rpi
#
# Hashes below are for v1.4.0. See packaging/README.md for the refresh procedure.
class Rpi < Formula
  desc "Rust-native, library-first coding-agent runtime and terminal CLI"
  homepage "https://rpi.laofu.online/"
  version "1.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bigfish1913/pi-rust/releases/download/v1.4.0/rpi-v1.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "9edddae531641ff26a3d95530e236344e9c43c965827112b568f2c61099cc35e"
    end
    # Intel macOS prebuilt binaries are installed via scripts/install.sh.
    # This formula currently covers Apple silicon on macOS.
  end

  on_linux do
    on_arm do
      url "https://github.com/bigfish1913/pi-rust/releases/download/v1.4.0/rpi-v1.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8d703673da7cd626dafb674e3594a89d0bd81c21a780ceb7c1fbbbd648afbd9d"
    end
    on_intel do
      url "https://github.com/bigfish1913/pi-rust/releases/download/v1.4.0/rpi-v1.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "050bc5e103144a18b41f32ba8e3f742448836470b12e7bb35b3b3721721ad5ec"
    end
  end

  def install
    bin.install "rpi"
  end

  test do
    assert_match "rpi", shell_output("#{bin}/rpi --version")
  end
end
