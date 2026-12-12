# Homebrew formula for the paxel/tap tap, rendered by the release workflow:
# it fills in the tagged version and the sha256 of each release tarball and
# pushes the result to paxel/homebrew-tap as Formula/claude-here.rb.
# Binary formula: it installs the prebuilt claude_here and claude_yolo.
class ClaudeHere < Formula
  desc "Run Claude Code in a project-scoped Docker sandbox with enforced git modes"
  homepage "https://github.com/paxel/claude-here"
  version "1.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/paxel/claude-here/releases/download/v1.0.1/claude_here-v1.0.1-aarch64-apple-darwin.tar.gz"
      sha256 "8498a180975c9ddcf6528a1179d2c842da2fc9bbbfbdebd1ec61a2be1047b806"
    end
    on_intel do
      url "https://github.com/paxel/claude-here/releases/download/v1.0.1/claude_here-v1.0.1-x86_64-apple-darwin.tar.gz"
      sha256 "3e56f65575894cf9d4cbe8b3b38539f4c0e75e674c6a7261fe62f66e9b98f9a5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/paxel/claude-here/releases/download/v1.0.1/claude_here-v1.0.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "44a93041c0efa3e9a7001abdb09a4aca994041327082098f444817d2568ea40b"
    end
    on_intel do
      url "https://github.com/paxel/claude-here/releases/download/v1.0.1/claude_here-v1.0.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "25b65a3470cad658a7493ba0d0e77126621fa8ab87ba89aa28548f8d66943d49"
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
