cask "nudge-focus" do
  version "2.0.3,202612291931"
  sha256 "714aaa1922a61c0832e1cd83bd119409b12f147edcf98fe470f52dbe38297e3a"

  url "https://nudgefocus.app/releases/Nudge-#{version.csv.first}-#{version.csv.second}.dmg"
  name "Nudge"
  desc "App and website blocker, offline dictation, clipboard history, and screenshots"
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
