cask "moonlight-qt-vplus" do
  version "6.5.12"
  sha256 "0fe261dae720183754711eb7ac4905ef195392b17bf02ddaba0b19cb0d69f6f3"

  url "https://github.com/qiin2333/moonlight-qt/releases/download/v6.5.12/Moonlight-VPlus-6.5.12-universal.dmg"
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
