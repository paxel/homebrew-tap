# Homebrew formula for the paxel/tap tap, rendered by the release workflow:
# it fills in the tagged version and the sha256 of each release tarball and
# pushes the result to paxel/homebrew-tap as Formula/claude-here.rb.
# Binary formula: it installs the prebuilt claude_here and claude_yolo.
class ClaudeHere < Formula
  desc "Run Claude Code in a project-scoped Docker sandbox with enforced git modes"
  homepage "https://github.com/paxel/claude-here"
  version "0.10.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/paxel/claude-here/releases/download/v0.10.0/claude_here-v0.10.0-aarch64-apple-darwin.tar.gz"
      sha256 "3f799f083f7b59a99876dea00827c5a366b4319600d9c1f4ec5ce0d3b321ab72"
    end
    on_intel do
      url "https://github.com/paxel/claude-here/releases/download/v0.10.0/claude_here-v0.10.0-x86_64-apple-darwin.tar.gz"
      sha256 "49e8dac0e693fdceb2e8034e650032ef6c4ae8161f0477ac6401c2779a461023"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/paxel/claude-here/releases/download/v0.10.0/claude_here-v0.10.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "32ed0a0d05caaf2c94455cdafdce579374ff284e179d1dec5eda598967d8bd2f"
    end
    on_intel do
      url "https://github.com/paxel/claude-here/releases/download/v0.10.0/claude_here-v0.10.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4a9906014ea61717107b0ba9a25537f5880cb52e3c9103d864b8a248c90048e1"
    end
  end

  def install
    bin.install "claude_here", "claude_yolo"
    generate_completions_from_executable(bin/"claude_here", "completions")
  end

  def caveats
    <<~EOS
      Requires Docker. Run `claude_here init` once to obtain a Claude token
      and seed the container home.
    EOS
  end

  test do
    assert_match "claude_here", shell_output("#{bin}/claude_here --version")
  end
end
