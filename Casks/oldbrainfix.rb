cask "oldbrainfix" do
  version "1.0.1"

  arch arm: "arm64", intel: "x86_64"
  sha256 arm:   "ced67c727f340b3c1041fb62825e8ef27a88b9e01cc9a9aa5c7e35116609cea4",
         intel: "f47d13bbb1affc2dfd1279db52692b08a31edae3a4758f6b71688fe3646f2e26"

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
