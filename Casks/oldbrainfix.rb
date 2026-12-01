cask "oldbrainfix" do
  version "0.11.0"

  arch arm: "arm64", intel: "x86_64"
  sha256 arm:   "14b4d0a13a63617a5ef72e7713248389e20205fb5c50d3854257962ae10c3678",
         intel: "e407668710b6fe5138daa22368f8aa00380648152135a447f74ab89e514239e1"

  url "https://github.com/paxel/oldbrainfix/releases/download/v#{version}/oldbrainfix-#{version}-macos-#{arch}.dmg"
  name "Old Brain Fix"
  desc "Capture a thought in seconds, get nagged until it is sorted or done"
  homepage "https://github.com/paxel/oldbrainfix"

  app "Old Brain Fix.app"
  binary "#{appdir}/Old Brain Fix.app/Contents/MacOS/oldbrainfix"

  caveats <<~EOS
    The app is not signed with an Apple Developer certificate. On first
    launch macOS refuses it: open System Settings, Privacy & Security, and
    choose Open Anyway.
  EOS
end
