cask "moonlight-qt-vplus" do
  version "6.5.10"
  sha256 "761438dbcfedbf48057cc77b41b55bf7405c9dd1a393fce875bb986b9f9a76eb"

  url "https://github.com/qiin2333/moonlight-qt/releases/download/v6.5.10/Moonlight-VPlus-6.5.10-universal.dmg"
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
