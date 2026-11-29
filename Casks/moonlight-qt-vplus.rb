cask "moonlight-qt-vplus" do
  version "6.5.8"
  sha256 "6d9cb7be4d3e0190e84e5d57d8691ec774b599433d14e6d1f7a12dc3d1245afd"

  url "https://github.com/qiin2333/moonlight-qt/releases/download/v6.5.8/Moonlight-VPlus-6.5.8-arm64.dmg"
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
