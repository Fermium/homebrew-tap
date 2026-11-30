cask "fill-light" do
  version "0.3.1"
  sha256 "ba0bb58838f7a15efde36f9e90cf23531f6a438fa520032c39db555fee6840a6"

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
