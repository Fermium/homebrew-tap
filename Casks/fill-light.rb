cask "fill-light" do
  version "0.3.0"
  sha256 "118840d1f2ffd38139f3309e6562964da3e07f810df62248d802c2575332e93b"

  url "https://fermium.ltd.uk/apps/fill-light/releases/#{version}/FillLight-#{version}.dmg"
  name "Fill Light"
  desc "Light your face on video calls with the edges of the screen"
  homepage "https://fermium.ltd.uk/apps/fill-light/"

  livecheck do
    url "https://fermium.ltd.uk/apps/fill-light/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :tahoe
  depends_on arch: :arm64

  app "Fill Light.app"

  uninstall quit:       "com.fermium.filllight",
            login_item: "Fill Light"

  zap trash: [
    "~/Library/Application Support/Fill Light",
    "~/Library/Caches/com.fermium.filllight",
    "~/Library/Preferences/com.fermium.filllight.plist",
  ]
end
