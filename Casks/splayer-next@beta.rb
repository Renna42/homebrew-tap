cask "splayer-next@beta" do
  arch arm: "arm64", intel: "x64"

  version "1.2.2-beta.2"
  sha256 arm:   "2a87223959255ddee36ee6863e1fe9d646b48e5ed26779e8cabb335bf9e8212b",
         intel: "163ceb8006560095fc045dc7b5e53b1c7327ea24ce47448eebfb956811118fb8"

  url "https://github.com/SPlayer-Dev/SPlayer-Next/releases/download/v#{version}/SPlayer-Next-#{version}-#{arch}.dmg"
  name "SPlayer-Next"
  desc "Cross-platform desktop music player"
  homepage "https://splayer-next.imsyy.top/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-beta\.?\d+)?)$/i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"]

        match = release["tag_name"]&.match(regex)
        next if match.blank?

        match[1]
      end
    end
  end

  depends_on macos: :ventura

  app "SPlayer-Next.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/top.imsyy.splayer-next.sfl*",
    "~/Library/Application Support/CrashReporter/SPlayer-Next_*.plist",
    "~/Library/Application Support/SPlayer-Next",
    "~/Library/Preferences/top.imsyy.splayer-next.plist",
  ]
end
