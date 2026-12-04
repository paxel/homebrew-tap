# Homebrew formula for the paxel/tap tap, rendered by the release workflow:
# it fills in the tagged version and the sha256 of each release tarball and
# pushes the result to paxel/homebrew-tap as Formula/claude-here.rb.
# Binary formula: it installs the prebuilt claude_here and claude_yolo.
class ClaudeHere < Formula
  desc "Run Claude Code in a project-scoped Docker sandbox with enforced git modes"
  homepage "https://github.com/paxel/claude-here"
  version "0.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/paxel/claude-here/releases/download/v0.9.0/claude_here-v0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "49ef919c168713744ea84a95398a6eaa5b74f87f7a1a0c83a1420610426eff83"
    end
    on_intel do
      url "https://github.com/paxel/claude-here/releases/download/v0.9.0/claude_here-v0.9.0-x86_64-apple-darwin.tar.gz"
      sha256 "a9a5c22261070b86b4d29c30337d501aa6a158b4c752ea3e46c3bbf525be0228"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/paxel/claude-here/releases/download/v0.9.0/claude_here-v0.9.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "77eca317df1a3cf95e32692656bead5e78d4aa50f36bcc7a405f1c14e4c524c9"
    end
    on_intel do
      url "https://github.com/paxel/claude-here/releases/download/v0.9.0/claude_here-v0.9.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "88f7af443c84864cbfb4768baac486360558898dd84b28c4338cc269f28f52f0"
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
