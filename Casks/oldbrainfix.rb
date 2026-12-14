cask "oldbrainfix" do
  version "1.2.0"

  arch arm: "arm64", intel: "x86_64"
  sha256 arm:   "a09b5aa602bf3b6d6b7042dd6a6c7fd30dd000b3be5e863a5bc250c1f3bf33a1",
         intel: "196538db324c4654529d2cb0b06087abeeba859a459e9eb20e367bd0fbbb9330"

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
