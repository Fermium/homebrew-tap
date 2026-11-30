cask "wallboard" do
  version "0.1.0"
  sha256 "24d0fac96f591639aca7d9482bd0a23220c7ac3a8dd60d6852033c59eddad152"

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
