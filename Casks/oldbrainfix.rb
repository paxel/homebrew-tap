cask "oldbrainfix" do
  version "1.3.2"

  arch arm: "arm64", intel: "x86_64"
  sha256 arm:   "92b994ff5a5b935f5c9613140ee8b9beef4a3f5e36d2dfee8a33a5ad0407bd6f",
         intel: "481c533fbe2583bdf2d23df7551a35ccd17fcff942ea997d4fbf1118a3ab9249"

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
