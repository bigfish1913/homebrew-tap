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
      sha256 "1d9c6396cce11f8e6abf7ca8dd68df31f0e9f2cdaa5535f087ac75749f90333d"
    end
    # Intel macOS prebuilt binaries are installed via scripts/install.sh.
    # This formula currently covers Apple silicon on macOS.
  end

  on_linux do
    on_arm do
      url "https://github.com/bigfish1913/pi-rust/releases/download/v1.2.0/rpi-v1.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "60795c7078f27f96abda4c24420212a538e8ba11f08c08509e98f885497ba26b"
    end
    on_intel do
      url "https://github.com/bigfish1913/pi-rust/releases/download/v1.2.0/rpi-v1.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "885472ca090e0e279abd8d7c4d9851999e42981461ae36d40cda1cfbaa994cf4"
    end
  end

  def install
    bin.install "rpi"
  end

  test do
    assert_match "rpi", shell_output("#{bin}/rpi --version")
  end
end
