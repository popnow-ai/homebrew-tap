class Popnow < Formula
  desc "Official CLI for the PopNow AI media and chat API"
  homepage "https://popnow.ai"
  url "https://registry.npmjs.org/@popnow/cli/-/cli-0.4.0.tgz"
  sha256 "ea5c682c81362af6877ff3cb93026a91ca799d062e2c11d61caea58c8509524b"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/popnow --version")
  end
end
