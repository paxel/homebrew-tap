cask "oldbrainfix" do
  version "1.2.1"

  arch arm: "arm64", intel: "x86_64"
  sha256 arm:   "6e1e4346b41c49a1dc0f472b9d5aa83ac8e6159efafc746db287162c4e42784e",
         intel: "651a44b5b2bdeea52fc4b3cb2740aebefceeff0acd80a4951cd0c9e491dea21d"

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
