# Homebrew formula for the paxel/tap tap, rendered by the release workflow:
# it fills in the tagged version and the sha256 of each release tarball and
# pushes the result to paxel/homebrew-tap as Formula/claude-here.rb.
# Binary formula: it installs the prebuilt claude_here and claude_yolo.
class ClaudeHere < Formula
  desc "Run Claude Code in a project-scoped Docker sandbox with enforced git modes"
  homepage "https://github.com/paxel/claude-here"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/paxel/claude-here/releases/download/v0.8.0/claude_here-v0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "239e1d183d5b52728853a232ca64f9826a212d0c4bed0126c88e1a00035dd775"
    end
    on_intel do
      url "https://github.com/paxel/claude-here/releases/download/v0.8.0/claude_here-v0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "8b60f23d1ffb34090052dc0baef6c29ecfd203358ac2e5138cd58c87fd766492"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/paxel/claude-here/releases/download/v0.8.0/claude_here-v0.8.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "713f3869251990f6c5f7a28ce2e1a9fe3b2acf4fa8e0f5bbd9f3fa7ef5e4a925"
    end
    on_intel do
      url "https://github.com/paxel/claude-here/releases/download/v0.8.0/claude_here-v0.8.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "31f4052219c0387e8d67fcc7d4077c067dfd49068450fdbc5b0a541fd8922c21"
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
