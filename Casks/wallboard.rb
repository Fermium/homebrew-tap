cask "wallboard" do
  version "0.1.1"
  sha256 "6a5e06a0f63ebb209742fca627ad791516284dbc9cdcb32762fb4f92a833056d"

  url "https://fermium.ltd.uk/apps/wallboard/releases/#{version}/Wallboard-#{version}.dmg"
  name "Wallboard"
  desc "Fill a display with web pages that agents arrange through a local API"
  homepage "https://fermium.ltd.uk/apps/wallboard/"

  livecheck do
    url "https://fermium.ltd.uk/apps/wallboard/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :tahoe
  depends_on arch: :arm64

  app "Wallboard.app"

  uninstall quit:       "com.fermium.wallboard",
            login_item: "Wallboard"

  zap trash: [
    "~/Library/Application Support/Wallboard",
    "~/Library/Caches/com.fermium.wallboard",
    "~/Library/Logs/Wallboard",
    "~/Library/Preferences/com.fermium.wallboard.plist",
  ]
end
