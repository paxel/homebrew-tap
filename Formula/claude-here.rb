# Homebrew formula for the paxel/tap tap, rendered by the release workflow:
# it fills in the tagged version and the sha256 of each release tarball and
# pushes the result to paxel/homebrew-tap as Formula/claude-here.rb.
# Binary formula: it installs the prebuilt claude_here and claude_yolo.
class ClaudeHere < Formula
  desc "Run Claude Code in a project-scoped Docker sandbox with enforced git modes"
  homepage "https://github.com/paxel/claude-here"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/paxel/claude-here/releases/download/v1.0.0/claude_here-v1.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "78b7ed66c598c41c658cfce543591d85c69bbb222f42ef9ed59d9e14f5fbe07c"
    end
    on_intel do
      url "https://github.com/paxel/claude-here/releases/download/v1.0.0/claude_here-v1.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "feeb6814da4c0215766be4ca93dafe126ea0519553f149cdeb3c9b0127b34db2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/paxel/claude-here/releases/download/v1.0.0/claude_here-v1.0.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "95ac6daa08f1711ab99cf14025cc9abee64c7664fd90cdf953e3276a0798b057"
    end
    on_intel do
      url "https://github.com/paxel/claude-here/releases/download/v1.0.0/claude_here-v1.0.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "48ff9aff96b55ddbed0e4771c7f8eb4d29e72234a27decd1a3a141344cbbbe90"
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
