class Wai < Formula
  desc "Local-first Agent Change Inspector: links Git changes to coding-agent evidence"
  homepage "https://ivantokar.com/oss/wai/"
  version "0.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ivantokar/wai/releases/download/v0.0.1/wai-0.0.1-aarch64-apple-darwin.tar.gz"
      sha256 "88d18becd332a2e9bb5bf18933d07e2994003e6d66a37354a42f00844ebfabde"
    end
    on_intel do
      url "https://github.com/ivantokar/wai/releases/download/v0.0.1/wai-0.0.1-x86_64-apple-darwin.tar.gz"
      sha256 "6a0007869c61b40c50e72f37fec04e806781d06cb9a7dcf5d7858302096b12a0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ivantokar/wai/releases/download/v0.0.1/wai-0.0.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a4997d4cf98053c260cbe59dc5d6b5686cb3c47c5e30e8ad163ff4ed0b073cd0"
    end
  end

  depends_on "git"

  def install
    bin.install Dir["wai-*/wai"].first => "wai"
  end

  test do
    assert_match "wai 0.0.1", shell_output("#{bin}/wai --version")
  end
end
