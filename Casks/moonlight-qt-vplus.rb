cask "moonlight-qt-vplus" do
  version "6.6.1"
  sha256 "54ce6a3e59ddbdbcc0271a0cb71a3fe89d071c62680832b4309a67885a6c8016"

  url "https://github.com/qiin2333/moonlight-qt/releases/download/v6.6.1/Moonlight-VPlus-6.6.1-universal.dmg"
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
