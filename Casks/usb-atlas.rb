cask "usb-atlas" do
  version "0.2.2"
  sha256 "ac9edaa885e9a3e72f54e08477075ba285e9652fe582e73a06c3bf949f72a249"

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
