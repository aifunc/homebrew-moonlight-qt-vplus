cask "moonlight-qt-vplus" do
  version "6.6.2"
  sha256 "fa257f6644b06e18113b5d2d64e588c59bb320080826388cbb96d7454b369f69"

  url "https://github.com/qiin2333/moonlight-qt/releases/download/v6.6.2/Moonlight-VPlus-6.6.2-universal.dmg"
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
