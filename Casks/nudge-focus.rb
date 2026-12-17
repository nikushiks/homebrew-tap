cask "nudge-focus" do
  version "1.5,202612120749"
  sha256 "e72fe05ddc4c2e173ed42fc54672c7b9cdb5355913c74505e5d70e159ec5e2af"

  url "https://nudgefocus.app/releases/Nudge-#{version.csv.first}-#{version.csv.second}.dmg"
  name "Nudge Focus"
  desc "App and website blocker with Pomodoro timer and local time tracking"
  homepage "https://nudgefocus.app/"

  livecheck do
    url "https://nudgefocus.app/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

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
