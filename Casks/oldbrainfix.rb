cask "oldbrainfix" do
  version "1.3.1"

  arch arm: "arm64", intel: "x86_64"
  sha256 arm:   "8945a0a79c4c4a21fbe0daffd41f55f36ccf55e2f69331d604129119e13a5f9f",
         intel: "c078c47576b95ee8f83151f2b2154ff2766cdd2bd73af0bd73cc4c3926f49532"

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
