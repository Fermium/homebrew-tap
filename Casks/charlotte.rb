cask "charlotte" do
  version "0.1.1"
  sha256 "47652980f4c11e648f17a7ae40881b5ca919b0d18b465e1d2f95194c89e4fc00"

  url "https://fermium.ltd.uk/apps/charlotte/releases/#{version}/Charlotte-#{version}.dmg"
  name "Charlotte"
  desc "Small spider that builds a real orb web in a corner of the screen"
  homepage "https://fermium.ltd.uk/apps/charlotte/"

  livecheck do
    url "https://fermium.ltd.uk/apps/charlotte/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :tahoe
  depends_on arch: :arm64

  app "Charlotte.app"

  uninstall quit:       "com.fermium.charlotte",
            login_item: "Charlotte"

  zap trash: [
    "~/Library/Caches/com.fermium.charlotte",
    "~/Library/HTTPStorages/com.fermium.charlotte",
    "~/Library/Preferences/com.fermium.charlotte.plist",
  ]
end
