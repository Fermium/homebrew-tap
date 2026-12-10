cask "holler" do
  version "0.1.0"
  sha256 "59f9b303c23401ded5adf617e4f01c71e8c452c8f6d5278effdd2b696616165f"

  url "https://github.com/Fermium/holler/releases/download/v#{version}/Holler-#{version}.dmg"
  name "Holler"
  desc "Big, loud notifications for AI agents: chime, voice and big type on screen"
  homepage "https://fermium.ltd.uk/apps/holler/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Holler.app"

  uninstall quit:       "com.fermium.holler",
            login_item: "Holler"

  zap trash: [
    "~/Library/Application Support/Holler",
    "~/Library/Caches/com.fermium.holler",
    "~/Library/Caches/Holler",
    "~/Library/Logs/Holler",
    "~/Library/Preferences/com.fermium.holler.plist",
  ]
end
