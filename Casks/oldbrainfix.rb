cask "oldbrainfix" do
  version "1.3.3"

  arch arm: "arm64", intel: "x86_64"
  sha256 arm:   "760287f47a6b5e0409948da92d81ecf03991b8384848f2d1be6c5bdf0b632c88",
         intel: "c5c0e5d87e7737aebbc3ffa6d033b1d6c1f5dcec8bcfa15726259f8a56b85bbb"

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
