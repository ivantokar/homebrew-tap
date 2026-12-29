class Hokusai < Formula
  desc "First-party CLI for Hokusai image operations and benchmarks"
  homepage "https://github.com/ivantokar/hokusai"
  url "https://github.com/ivantokar/hokusai/releases/download/v2.2.4/hokusai-2.2.4-arm64-apple-darwin.tar.gz"
  sha256 "1c82921d8bb4968ff2b67596906970555468e99be6bcb4d4afdca9642788ed06"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos
  depends_on "cairo"
  depends_on "vips"

  def install
    bin.install "hokusai"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hokusai --version")
    assert_match "First-party CLI", shell_output("#{bin}/hokusai --help")
  end
end
