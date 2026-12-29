class Wai < Formula
  desc "Local-first Agent Change Inspector: links Git changes to coding-agent evidence"
  homepage "https://ivantokar.com/oss/wai/"
  version "0.0.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ivantokar/wai/releases/download/v0.0.4/wai-0.0.4-aarch64-apple-darwin.tar.gz"
      sha256 "cccd24113b1ded4fd7ea9c17521be8f70f1852e068b62613b1d725d06d4b4a4c"
    end
    on_intel do
      url "https://github.com/ivantokar/wai/releases/download/v0.0.4/wai-0.0.4-x86_64-apple-darwin.tar.gz"
      sha256 "d72cf30e1cf9c9b3319c3c163e647d0517af2d90ecaa3a323a539837603f1253"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ivantokar/wai/releases/download/v0.0.4/wai-0.0.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "815d43c15b3091710d15539cde6ecc5ac4ea2e33d49af9f8d1dcd66020503b7f"
    end
  end

  depends_on "git"

  def install
    bin.install "wai"
  end

  test do
    assert_match "wai 0.0.4", shell_output("#{bin}/wai --version")
  end
end
