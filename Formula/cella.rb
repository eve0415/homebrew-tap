class Cella < Formula
  desc "Dev containers reinvented"
  homepage "https://github.com/eve0415/cella"
  version "0.10.3"
  license "GPL-3.0"

  on_macos do
    on_arm do
      url "https://github.com/eve0415/cella/releases/download/v0.10.3/cella-v0.10.3-aarch64-apple-darwin.tar.gz"
      sha256 "adcb34299ad3f8032cf4af3590c40b1eb4afdcfeffaf40a2520d0086103d2594"
    end
    on_intel do
      url "https://github.com/eve0415/cella/releases/download/v0.10.3/cella-v0.10.3-x86_64-apple-darwin.tar.gz"
      sha256 "b61cb31a11d008513ffbc79c17b1e43a77171feef93563677a173e6c6799584e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eve0415/cella/releases/download/v0.10.3/cella-v0.10.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b22890398139b773b950fe698abcb800b45536f31ddf423bd9661aacdc87e3a5"
    end
    on_intel do
      url "https://github.com/eve0415/cella/releases/download/v0.10.3/cella-v0.10.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ec008e1c54db37af599491ab149859914c626e67883f9d0c5c079aff846bafd8"
    end
  end

  def install
    bin.install "cella"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cella --version")
  end
end
