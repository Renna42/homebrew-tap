cask "splayer-next" do
  arch arm: "arm64", intel: "x64"

  version "1.2.1"
  sha256 arm:   "1d2aad92ea43268a7dea918074190a71b703541898f39023f009996ece97f694",
         intel: "ddde5c572d77957fd28d51afdfae1ffbf4c94d01197bc0d063e6f10a334d6fed"

  url "https://github.com/SPlayer-Dev/SPlayer-Next/releases/download/v#{version}/SPlayer-Next-#{version}-#{arch}.dmg"
  name "SPlayer-Next"
  desc "Cross-platform desktop music player"
  homepage "https://splayer-next.imsyy.top/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "SPlayer-Next.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/top.imsyy.splayer-next.sfl*",
    "~/Library/Application Support/CrashReporter/SPlayer-Next_*.plist",
    "~/Library/Application Support/SPlayer-Next",
    "~/Library/Preferences/top.imsyy.splayer-next.plist",
  ]
end
