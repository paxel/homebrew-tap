# Homebrew formula for the paxel/tap tap, rendered by the release workflow:
# it fills in the tagged version and the sha256 of each release tarball and
# pushes the result to paxel/homebrew-tap as Formula/mistral-here.rb.
# Binary formula: it installs the prebuilt mistral_here and mistral_yolo.
class MistralHere < Formula
  desc "Run Mistral Vibe in a project-scoped Docker sandbox with enforced git modes"
  homepage "https://github.com/paxel/mistral-here"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/paxel/mistral-here/releases/download/v0.1.0/mistral_here-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "107952bb5b7fcbd17f0b9df90d3d277f9a1737975328b83153d58cf549f33aea"
    end
    on_intel do
      url "https://github.com/paxel/mistral-here/releases/download/v0.1.0/mistral_here-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "101d4065df0092274abd9e8523dcc50225b0d10f73abc6fc8bc3f060bdd83a33"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/paxel/mistral-here/releases/download/v0.1.0/mistral_here-v0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "66254964f1a764013008bd6054b5e49fda9e3afddccdb6390ea9fcbae191e906"
    end
    on_intel do
      url "https://github.com/paxel/mistral-here/releases/download/v0.1.0/mistral_here-v0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "555b2cd296b756cde6981f4f354589d77c3b8a1601bb3440ec141d9f8a3c57f8"
    end
  end

  def install
    bin.install "mistral_here", "mistral_yolo"
    generate_completions_from_executable(bin/"mistral_here", "completions")
  end

  def caveats
    <<~EOS
      Requires Docker. Run `mistral_here init` once to obtain a Mistral token
      and seed the container home.
    EOS
  end

  test do
    assert_match "mistral_here", shell_output("#{bin}/mistral_here --version")
  end
end
