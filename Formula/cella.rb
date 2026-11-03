class Cella < Formula
  desc "Dev containers reinvented"
  homepage "https://github.com/eve0415/cella"
  version "0.10.2"
  license "GPL-3.0"

  on_macos do
    on_arm do
      url "https://github.com/eve0415/cella/releases/download/v0.10.2/cella-v0.10.2-aarch64-apple-darwin.tar.gz"
      sha256 "c2606f36d72e0e1fb2c2a299ade7a0b53b86aefc2df75a97a508c1a52121d79d"
    end
    on_intel do
      url "https://github.com/eve0415/cella/releases/download/v0.10.2/cella-v0.10.2-x86_64-apple-darwin.tar.gz"
      sha256 "1cea22b16bbd0b0a79d0c1ce03fba95fa9d21d1ef292c18d4c60af5b75d1ee89"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eve0415/cella/releases/download/v0.10.2/cella-v0.10.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b5fc8bc221ce0c76f45736fc7d3827b7ff4aefdd0179895339af8878c527efbb"
    end
    on_intel do
      url "https://github.com/eve0415/cella/releases/download/v0.10.2/cella-v0.10.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d1f7459e2c3e52ff520d74a00d906ef23548b21f3566a8bde14c5956a770bc9a"
    end
  end

  def install
    bin.install "cella"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cella --version")
  end
end
