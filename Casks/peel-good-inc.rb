cask "peel-good-inc" do
  version "0.8.4"
  sha256 "983e3719d88c6c3916999ee4fadb827511a303aedfc52efd03ffea3b5251de08"

  url "https://fermium.ltd.uk/apps/peel-good-inc/releases/#{version}/PeelGoodInc-#{version}.dmg"
  name "Peel Good Inc."
  desc "Menu bar app that prints any PDF, SVG or image as a thermal printer label"
  homepage "https://fermium.ltd.uk/apps/peel-good-inc/"

  livecheck do
    url "https://fermium.ltd.uk/apps/peel-good-inc/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :sequoia

  app "Peel Good Inc.app"
  # The CLI lives in Contents/Helpers: "peelgood" and the app's "PeelGood" executable clash on APFS.
  binary "#{appdir}/Peel Good Inc.app/Contents/Helpers/peelgood"
  # The same command under a short name.
  manpage "#{appdir}/Peel Good Inc.app/Contents/Resources/peelgood.1"
  bash_completion "#{appdir}/Peel Good Inc.app/Contents/Resources/completions/peelgood.bash"
  zsh_completion "#{appdir}/Peel Good Inc.app/Contents/Resources/completions/_peelgood"
  fish_completion "#{appdir}/Peel Good Inc.app/Contents/Resources/completions/peelgood.fish"

  # com.fermiumlabs.labelize and the Labelize folders: the old name, from before the rename.
  uninstall quit: [
    "com.fermium.peelgood",
    "com.fermiumlabs.labelize", # old name
  ]

  zap trash: [
    "~/Library/Application Support/Labelize", # old name
    "~/Library/Application Support/Peel Good",
    "~/Library/Caches/com.fermium.peelgood",
    "~/Library/Caches/com.fermiumlabs.labelize", # old name
    "~/Library/HTTPStorages/com.fermium.peelgood",
    "~/Library/HTTPStorages/com.fermiumlabs.labelize", # old name
    "~/Library/Logs/Labelize", # old name
    "~/Library/Logs/Peel Good",
    "~/Library/Preferences/com.fermium.peelgood.plist",
    "~/Library/Preferences/com.fermiumlabs.labelize.plist", # old name
    "~/Library/Saved Application State/com.fermium.peelgood.savedState",
    "~/Library/Saved Application State/com.fermiumlabs.labelize.savedState", # old name
  ]
end
