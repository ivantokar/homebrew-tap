class Wai < Formula
  desc "Local-first Agent Change Inspector: links Git changes to coding-agent evidence"
  homepage "https://ivantokar.com/oss/wai/"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ivantokar/wai/releases/download/v0.1.1/wai-0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "13a34428e9958ca298149f083d458ec7b411f0cb6fd319eebe4ddebb4dfddfca"
    end
    on_intel do
      url "https://github.com/ivantokar/wai/releases/download/v0.1.1/wai-0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "0d91acb0b69f268b32484453e7c9e7d0911bdf7ba998b251856c7cd81bcef1ae"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ivantokar/wai/releases/download/v0.1.1/wai-0.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fd31b44be5821f5a09fecce60876e488f8912528f69ecedd9f7345776b4c42dc"
    end
  end

  depends_on "git"

  def install
    bin.install "wai"
  end

  test do
    assert_match "wai 0.1.1", shell_output("#{bin}/wai --version")
  end
end
