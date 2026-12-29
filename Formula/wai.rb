class Wai < Formula
  desc "Local-first Agent Change Inspector: links Git changes to coding-agent evidence"
  homepage "https://ivantokar.com/oss/wai/"
  version "0.0.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ivantokar/wai/releases/download/v0.0.2/wai-0.0.2-aarch64-apple-darwin.tar.gz"
      sha256 "035bfb7d3c34980998ec7e29441a7a83c7bf0bf9fd7d84290813c257f398d3df"
    end
    on_intel do
      url "https://github.com/ivantokar/wai/releases/download/v0.0.2/wai-0.0.2-x86_64-apple-darwin.tar.gz"
      sha256 "445510dd48ff08eefd287c48a0b04e5dbed53587eadbadcbb3a0a42ae9e1573a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ivantokar/wai/releases/download/v0.0.2/wai-0.0.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6dab5bb8b0f94083f9fd25e340e332e31f8eeea55feedf6982b6fe6f8ff057e6"
    end
  end

  depends_on "git"

  def install
    bin.install "wai"
  end

  test do
    assert_match "wai 0.0.2", shell_output("#{bin}/wai --version")
  end
end
