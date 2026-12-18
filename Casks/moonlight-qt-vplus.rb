cask "moonlight-qt-vplus" do
  version "6.6.0"
  sha256 "adb0a8e3fa8d136b1235832bb723d86d3924f8c57de7214b692464c9df0aab6b"

  url "https://github.com/qiin2333/moonlight-qt/releases/download/v6.6.0/Moonlight-VPlus-6.6.0-universal.dmg"
  name "Moonlight Qt V+"
  desc "Modified Moonlight game streaming client (qiin2333 fork)"
  homepage "https://github.com/qiin2333/moonlight-qt"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Moonlight.app"

  zap trash: [
    "~/Library/Application Support/Moonlight",
    "~/Library/Preferences/com.moonlight-stream.Moonlight.plist",
    "~/Library/Saved Application State/com.moonlight-stream.Moonlight.savedState"
  ]
end
