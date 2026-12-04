# Homebrew formula for the paxel/tap tap, rendered by the release workflow:
# it fills in the tagged version and the sha256 of each release tarball and
# pushes the result to paxel/homebrew-tap as Formula/claude-here.rb.
# Binary formula: it installs the prebuilt claude_here and claude_yolo.
class ClaudeHere < Formula
  desc "Run Claude Code in a project-scoped Docker sandbox with enforced git modes"
  homepage "https://github.com/paxel/claude-here"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/paxel/claude-here/releases/download/v0.7.0/claude_here-v0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "dfd550110fc7a28cb04f9fc437a1c67ce91669d6ff688937f013f8306d2ebeec"
    end
    on_intel do
      url "https://github.com/paxel/claude-here/releases/download/v0.7.0/claude_here-v0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "4d134137b72567c83f3a3f7088b583d455424f60048a4dd2cbb3c1a686ca2c30"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/paxel/claude-here/releases/download/v0.7.0/claude_here-v0.7.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "538fe69e35442cbe37f11fa37e10a30a7512ead66f0f87a3bf8a05a9914db42d"
    end
    on_intel do
      url "https://github.com/paxel/claude-here/releases/download/v0.7.0/claude_here-v0.7.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ab4afbae30e98263ff4d5e8c0f273a23549fb38c4c234f96cd38f5b15f56e84f"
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
