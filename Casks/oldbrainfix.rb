cask "oldbrainfix" do
  version "1.0.0"

  arch arm: "arm64", intel: "x86_64"
  sha256 arm:   "82ff2ec9e435ee879e9cde17b06bb829a240f04a3f937e07fd7cf037ce571305",
         intel: "f58ae89c577a5d619eb0fa48e26e3839c231337543e6862b7f1b3e1bb888b74f"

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
