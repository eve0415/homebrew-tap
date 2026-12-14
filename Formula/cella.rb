class Cella < Formula
  desc "Dev containers reinvented"
  homepage "https://github.com/eve0415/cella"
  version "0.11.0"
  license "GPL-3.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/eve0415/cella/releases/download/v0.11.0/cella-v0.11.0-aarch64-apple-darwin.tar.gz"
    sha256 "04e238299cff5ec715ef8d903910cf568aae0a7b5a42e8e328336a148c91bcdb"
  end

  on_linux do
    on_arm do
      url "https://github.com/eve0415/cella/releases/download/v0.11.0/cella-v0.11.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1a58fcd073526850f6e8f2c8701f444dfeb8f9c7f91ee8f2569a0cabeb997f75"
    end
    on_intel do
      url "https://github.com/eve0415/cella/releases/download/v0.11.0/cella-v0.11.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bf29c8c01e617a84f7997ea38accb2ccdcd4f1dd473a0ae64f0040d74e90b89d"
    end
  end

  def install
    bin.install "cella"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cella --version")
  end
end
