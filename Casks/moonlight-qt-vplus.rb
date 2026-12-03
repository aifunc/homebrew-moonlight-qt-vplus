cask "moonlight-qt-vplus" do
  version "6.5.11"
  sha256 "afc0207d044d9176b61ef5279b312b2e10807c475b0d2f13b955cfa5e10efec2"

  url "https://github.com/qiin2333/moonlight-qt/releases/download/v6.5.11/Moonlight-VPlus-6.5.11-universal.dmg"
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
