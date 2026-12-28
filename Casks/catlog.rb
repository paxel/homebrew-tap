cask "catlog" do
  version "2.7.0"

  arch arm: "arm64", intel: "x86_64"
  sha256 arm:   "14687fa3b9e8beda00042a843545a919736d15480aa3dd5b0289fafc5358d967",
         intel: "affc6a5ccfa3cda7ca9917dc1ff77fc4969a935291308a37d05cb4180325b552"

  url "https://github.com/paxel/cat-a-log/releases/download/v#{version}/catlog-#{version}-macos-#{arch}.dmg"
  name "cat(a)log"
  desc "Local-first catalog for foster cats — no server, no account"
  homepage "https://github.com/paxel/cat-a-log"

  app "catlog.app"

  caveats <<~EOS
    The app is not signed with an Apple Developer certificate. On first
    launch, right-click the app and choose Open.
  EOS
end
