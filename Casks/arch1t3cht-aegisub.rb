cask "arch1t3cht-aegisub" do
  arch arm: "arm64", intel: "x86_64"

  version "3.5.1,migration06-01"
  sha256 arm:   "0d87694b59759f36a2ff2dfba9bc5112255487a16f29a422f37a307d3f6ab5c3",
         intel: "20a119b01e6dbd002b829d99ed722a9322a69f887d9239846e84b2ad5e77aeb3"

  url "https://github.com/arch1t3cht/Aegisub/releases/download/#{version.csv.second}/macOS.#{arch}.Release.-.ad-hoc.installer.zip"
  name "arch1t3cht's Aegisub \"fork\""
  desc "Cross-platform advanced subtitle editor, with new feature branches"
  homepage "https://github.com/arch1t3cht/Aegisub/"

  livecheck do
    skip "Manually maintained or pinned version"
  end

  conflicts_with cask: "aegisub"
  depends_on macos: :ventura

  app "Aegisub.app"

  uninstall quit: "com.aegisub.aegisub"

  zap trash: [
    "~/Library/Application Support/Aegisub",
    "~/Library/Preferences/com.aegisub.aegisub.plist",
    "~/Library/Saved Application State/com.aegisub.aegisub.savedState",
  ]
end
