cask "usb-atlas" do
  version "0.2.0"
  sha256 "d6f6b3658a3d75f63cc2469eb0eea32925711f0bdbad1b133886516ca1abddf8"

  url "https://fermium.ltd.uk/apps/usb-atlas/releases/#{version}/USBAtlas-#{version}.dmg"
  name "USB Atlas"
  desc "Live map of everything plugged into your Mac over USB and Thunderbolt"
  homepage "https://fermium.ltd.uk/apps/usb-atlas/"

  livecheck do
    url "https://fermium.ltd.uk/apps/usb-atlas/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :tahoe

  app "USB Atlas.app"

  uninstall quit: "com.fermium.usbatlas"

  # Settings and the window frame are the only things it saves.
  zap trash: "~/Library/Preferences/com.fermium.usbatlas.plist"
end
