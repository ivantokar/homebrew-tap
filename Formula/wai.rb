class Wai < Formula
  desc "Local-first Agent Change Inspector: links Git changes to coding-agent evidence"
  homepage "https://ivantokar.com/oss/wai/"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ivantokar/wai/releases/download/v0.1.0/wai-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "6a53ea5eee3782d03725479eaaa9bf3e271ce657c70c44e70f00b92080e81f85"
    end
    on_intel do
      url "https://github.com/ivantokar/wai/releases/download/v0.1.0/wai-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "971595bc066b75d7ab05e42e980fb79a33d1d6e93c4f83f33bbc2e9f7d81c420"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ivantokar/wai/releases/download/v0.1.0/wai-0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4b8f68c1e0e744dae1acde98c0cfac4ae7074b20097893f7c8f91594e4056ad9"
    end
  end

  depends_on "git"

  def install
    bin.install "wai"
  end

  test do
    assert_match "wai 0.1.0", shell_output("#{bin}/wai --version")
  end
end
