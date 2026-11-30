cask "moonlight-qt-vplus" do
  version "6.5.9"
  sha256 "6203b08ac4427a549d0ccc58e1841e7b4787ddf5c7f93dd671057256a0fa51b1"

  url "https://github.com/qiin2333/moonlight-qt/releases/download/v6.5.9/Moonlight-VPlus-6.5.9-arm64.dmg"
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
