cask "moonlight-qt-vplus" do
  version "6.6.3"
  sha256 "f4e78955cc3728b615f4e05cdb6e6df1e7649e521d54781d538f6d7403970e14"

  url "https://github.com/qiin2333/moonlight-qt/releases/download/v6.6.3/Moonlight-VPlus-6.6.3-universal.dmg"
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
