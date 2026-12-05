# Homebrew formula for rpi.
#
# Not in homebrew-core: that requires notability (stars/forks) rpi does not have
# yet. It works today from a tap — publish this file as `Formula/rpi.rb` in a
# repo named `homebrew-tap` under the same owner, then:
#
#   brew tap bigfish1913/tap
#   brew install rpi
#
# Hashes below are for v0.36.2. See packaging/README.md for the refresh procedure.
class Rpi < Formula
  desc "Rust-native, library-first coding-agent runtime and terminal CLI"
  homepage "https://rpi.laofu.online/"
  version "0.36.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bigfish1913/pi-rust/releases/download/v0.36.2/rpi-v0.36.2-aarch64-apple-darwin.tar.gz"
      sha256 "c2ca87e07e79d405e344b5d7a1da6bf21d6e7140d59f9945056ff5c7c791498d"
    end
    # Intel macOS prebuilt binaries are installed via scripts/install.sh.
    # This formula currently covers Apple silicon on macOS.
  end

  on_linux do
    on_arm do
      url "https://github.com/bigfish1913/pi-rust/releases/download/v0.36.2/rpi-v0.36.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e99fe43c746b020eb829fbd28bfe313803676e427d36075b1c5df9d3753be7fc"
    end
    on_intel do
      url "https://github.com/bigfish1913/pi-rust/releases/download/v0.36.2/rpi-v0.36.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "65c6e54071e16dc05c254be3db12941fdd4d48365f76310fb43bb0003eafc98f"
    end
  end

  def install
    bin.install "rpi"
  end

  test do
    assert_match "rpi", shell_output("#{bin}/rpi --version")
  end
end
