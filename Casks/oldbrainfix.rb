cask "oldbrainfix" do
  version "0.10.0"

  arch arm: "arm64", intel: "x86_64"
  sha256 arm:   "61cb52e729cb1708f7821c6e01e50454639ea9749e643f82f6c5767ebf541c1f",
         intel: "e3af74c25c661bed66e076f70aebb39e2ee8a75ad69bac9c70b274ab62e731a8"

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
