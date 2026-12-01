cask "state-of-the-notch" do
  version "0.4.1"
  sha256 "7705c3b1f10ffff734e0fcf9a443698aaea7ed8d82516ee9dcd69ab245d77e8e"

  url "https://fermium.ltd.uk/apps/state-of-the-notch/releases/#{version}/StateOfTheNotch-#{version}.dmg"
  name "State of the Notch"
  desc "Live system stats in and around the MacBook notch"
  homepage "https://fermium.ltd.uk/apps/state-of-the-notch/"

  livecheck do
    url "https://fermium.ltd.uk/apps/state-of-the-notch/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :tahoe

  app "State of the Notch.app"

  uninstall quit: "com.fermium.notchstats"

  # Settings are the only thing it saves. NotchStats is the folder older builds used.
  zap trash: [
    "~/Library/Application Support/NotchStats",
    "~/Library/Preferences/com.fermium.notchstats.plist",
  ]
end
