class Cella < Formula
  desc "Dev containers reinvented"
  homepage "https://github.com/eve0415/cella"
  version "0.11.1"
  license "GPL-3.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/eve0415/cella/releases/download/v0.11.1/cella-v0.11.1-aarch64-apple-darwin.tar.gz"
    sha256 "498c2b6e233d2f0278f64894de0490dff7a7035ae320a74e86b790c6b12195c5"
  end

  on_linux do
    on_arm do
      url "https://github.com/eve0415/cella/releases/download/v0.11.1/cella-v0.11.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5c88ea67b1208f2c29d69d8555e04f97831ec9c54359ac15caa25990d4111b91"
    end
    on_intel do
      url "https://github.com/eve0415/cella/releases/download/v0.11.1/cella-v0.11.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "38a7647fb6890a23c098794a321faf7dcb37b2faeefc8c4ef67e531f7d95c2d4"
    end
  end

  def install
    bin.install "cella"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cella --version")
  end
end
