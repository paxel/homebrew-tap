cask "oldbrainfix" do
  version "1.2.2"

  arch arm: "arm64", intel: "x86_64"
  sha256 arm:   "07eb980e1b177bab7b2e90e222c0e84d4602b04a5a779fd54113226fd14ee9f2",
         intel: "840e9d40a2cb0cc7783fe0bc43c368a773a2d4a8bd10b48417ac8bafa8689a7d"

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
