cask "nudge-focus" do
  version "2.0.7,202612301804"
  sha256 "51d8541dc87756a3a21c13713deba681e01683efdaad8fb2d417544faee55f97"

  url "https://nudgefocus.app/releases/Nudge-#{version.csv.first}-#{version.csv.second}.dmg"
  name "Nudge"
  desc "Focus blocker, offline dictation, clipboard history and screenshot redaction"
  homepage "https://nudgefocus.app/"

  livecheck do
    url "https://nudgefocus.app/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Nudge.app"

  zap trash: [
    "~/Library/Application Support/Nudge",
    "~/Library/Caches/com.nudge.app",
    "~/Library/HTTPStorages/com.nudge.app",
    "~/Library/HTTPStorages/com.nudge.app.binarycookies",
    "~/Library/Preferences/com.nudge.app.plist",
    "~/Library/Saved Application State/com.nudge.app.savedState",
  ]
end
