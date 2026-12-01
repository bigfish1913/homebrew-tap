# Homebrew formula for rpi.
#
# Not in homebrew-core: that requires notability (stars/forks) rpi does not have
# yet. It works today from a tap — publish this file as `Formula/rpi.rb` in a
# repo named `homebrew-tap` under the same owner, then:
#
#   brew tap bigfish1913/tap
#   brew install rpi
#
# Hashes below are for v0.35.0. See packaging/README.md for the refresh procedure.
class Rpi < Formula
  desc "Rust-native, library-first coding-agent runtime and terminal CLI"
  homepage "https://rpi.laofu.online/"
  version "0.35.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bigfish1913/pi-rust/releases/download/v0.35.0/rpi-v0.35.0-aarch64-apple-darwin.tar.gz"
      sha256 "7914a74879aa90d6ee71e515f62a3cb43f7a4adac88405db44f6ed8334e92fed"
    end
    # Intel macOS prebuilt binaries are installed via scripts/install.sh.
    # This formula currently covers Apple silicon on macOS.
  end

  on_linux do
    on_arm do
      url "https://github.com/bigfish1913/pi-rust/releases/download/v0.35.0/rpi-v0.35.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c159e0786c6c0854972e77c2f797ee2326c8d0d81f2d00e02603cd407dd16164"
    end
    on_intel do
      url "https://github.com/bigfish1913/pi-rust/releases/download/v0.35.0/rpi-v0.35.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "acd6752b1ff35659faef95dad1f639ec41dad4843770181e5b085ba45a960235"
    end
  end

  def install
    bin.install "rpi"
  end

  test do
    assert_match "rpi", shell_output("#{bin}/rpi --version")
  end
end
