class Wai < Formula
  desc "Local-first Agent Change Inspector: links Git changes to coding-agent evidence"
  homepage "https://ivantokar.com/oss/wai/"
  version "0.0.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ivantokar/wai/releases/download/v0.0.3/wai-0.0.3-aarch64-apple-darwin.tar.gz"
      sha256 "72e21632f373415b3abb3eaafa1e566a2c6e53fbe3dca8cbc83ed7171bc8507b"
    end
    on_intel do
      url "https://github.com/ivantokar/wai/releases/download/v0.0.3/wai-0.0.3-x86_64-apple-darwin.tar.gz"
      sha256 "c614e62ed120690cc6db2780224f407ea6668ad73b15c1f64ff38af8f89b1017"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ivantokar/wai/releases/download/v0.0.3/wai-0.0.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "986360cea074cda607b177992a86d208c32273fdd1f35fcf77d78e711093b64c"
    end
  end

  depends_on "git"

  def install
    bin.install "wai"
  end

  test do
    assert_match "wai 0.0.3", shell_output("#{bin}/wai --version")
  end
end
