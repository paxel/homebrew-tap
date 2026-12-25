cask "oldbrainfix" do
  version "1.3.0"

  arch arm: "arm64", intel: "x86_64"
  sha256 arm:   "6429821403e9cfc94238c8fba9c3669641731d789292649e53fee04c845cc054",
         intel: "6b23be180606c777d33d03e129be49cc5be5b5cf1abf345736d8cce995b67e9a"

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
