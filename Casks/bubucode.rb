cask "bubucode" do
  version "0.2.1"
  sha256 "7744fc84e79e5b7938ef0d7ecafa2280cff3778ee99b43deb0cc5f739373859b"

  url "https://fermium.ltd.uk/apps/bubucode/releases/#{version}/BuBuCode-#{version}.dmg"
  name "BuBuCode"
  desc "Scan barcodes into any app with the Mac's own camera"
  homepage "https://fermium.ltd.uk/apps/bubucode/"

  livecheck do
    url "https://fermium.ltd.uk/apps/bubucode/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :tahoe
  depends_on arch: :arm64

  app "BuBuCode.app"

  uninstall quit:       "com.fermium.bubucode",
            login_item: "BuBuCode"

  zap trash: [
    "~/Library/Application Support/BuBuCode",
    "~/Library/Caches/com.fermium.bubucode",
    "~/Library/Preferences/com.fermium.bubucode.plist",
  ]
end
