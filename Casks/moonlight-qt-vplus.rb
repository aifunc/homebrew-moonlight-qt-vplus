cask "moonlight-qt-vplus" do
  version "6.6.4"
  sha256 "ef3849d1444f22b18cb2926173528e9cbd97868b0fa051a68681d9b82d9e05b9"

  url "https://github.com/qiin2333/moonlight-qt/releases/download/v6.6.4/Moonlight-VPlus-6.6.4-universal.dmg"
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
