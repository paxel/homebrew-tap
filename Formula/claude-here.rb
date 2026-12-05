# Homebrew formula for the paxel/tap tap, rendered by the release workflow:
# it fills in the tagged version and the sha256 of each release tarball and
# pushes the result to paxel/homebrew-tap as Formula/claude-here.rb.
# Binary formula: it installs the prebuilt claude_here and claude_yolo.
class ClaudeHere < Formula
  desc "Run Claude Code in a project-scoped Docker sandbox with enforced git modes"
  homepage "https://github.com/paxel/claude-here"
  version "0.9.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/paxel/claude-here/releases/download/v0.9.1/claude_here-v0.9.1-aarch64-apple-darwin.tar.gz"
      sha256 "7e8e02e18b07b9bfc70ceebc2aac11ff49421b0381728312ec13d0c3706567be"
    end
    on_intel do
      url "https://github.com/paxel/claude-here/releases/download/v0.9.1/claude_here-v0.9.1-x86_64-apple-darwin.tar.gz"
      sha256 "3611722c869869461c8df8b0742f917b333a7f1a2026f1e9694ef4576fed1074"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/paxel/claude-here/releases/download/v0.9.1/claude_here-v0.9.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a0951f52e862f9e35b6c172770476d34b93230999c5bf259d36d4725db5c2afb"
    end
    on_intel do
      url "https://github.com/paxel/claude-here/releases/download/v0.9.1/claude_here-v0.9.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "685545a703d1db5f0b27abf9cf7dd0c17d72304e1e5ee5eaf91e436ab9ed8c84"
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
