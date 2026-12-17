# Homebrew formula for rpi.
#
# Not in homebrew-core: that requires notability (stars/forks) rpi does not have
# yet. It works today from a tap — publish this file as `Formula/rpi.rb` in a
# repo named `homebrew-tap` under the same owner, then:
#
#   brew tap bigfish1913/tap
#   brew install rpi
#
# Hashes below are for v1.3.0. See packaging/README.md for the refresh procedure.
class Rpi < Formula
  desc "Rust-native, library-first coding-agent runtime and terminal CLI"
  homepage "https://rpi.laofu.online/"
  version "1.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bigfish1913/pi-rust/releases/download/v1.3.0/rpi-v1.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "a74aff3d00e710d64253f831c201cc599021f676155891021d77451352a9fb75"
    end
    # Intel macOS prebuilt binaries are installed via scripts/install.sh.
    # This formula currently covers Apple silicon on macOS.
  end

  on_linux do
    on_arm do
      url "https://github.com/bigfish1913/pi-rust/releases/download/v1.3.0/rpi-v1.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "366141e82b58dbb908b83853ae42e5e1b1dc29eee9dc1d601c6410d1be564316"
    end
    on_intel do
      url "https://github.com/bigfish1913/pi-rust/releases/download/v1.3.0/rpi-v1.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ca1ee2503bf2904b337e437f6949d3209489a9148c7a723da873b9e49f00087d"
    end
  end

  def install
    bin.install "rpi"
  end

  test do
    assert_match "rpi", shell_output("#{bin}/rpi --version")
  end
end
