# Homebrew formula for the paxel/tap tap, rendered by the release workflow:
# it fills in the tagged version and the sha256 of each release tarball and
# pushes the result to paxel/homebrew-tap as Formula/mistral-here.rb.
# Binary formula: it installs the prebuilt mistral_here and mistral_yolo.
class MistralHere < Formula
  desc "Run Mistral Vibe in a project-scoped Docker sandbox with enforced git modes"
  homepage "https://github.com/paxel/mistral-here"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/paxel/mistral-here/releases/download/v0.2.0/mistral_here-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "53cd55fcca60d9075a28ac70a16784bcf96f1c17301304123a1a8b88bfd94ead"
    end
    on_intel do
      url "https://github.com/paxel/mistral-here/releases/download/v0.2.0/mistral_here-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "04390c49d56d926351772a30267a79d2b154d7718d15866a551d4a78b7c020f6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/paxel/mistral-here/releases/download/v0.2.0/mistral_here-v0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "55342f9119712eaec472160689beb8a12c5b9ecf429d1173cf9ef59c8460f178"
    end
    on_intel do
      url "https://github.com/paxel/mistral-here/releases/download/v0.2.0/mistral_here-v0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f7296b40c2aa8c926d0847c2cd44972044e10485c5133a43bf1180bf9ac05c29"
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
