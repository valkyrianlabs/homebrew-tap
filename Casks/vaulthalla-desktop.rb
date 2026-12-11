# Homebrew cask for Vaulthalla Desktop, rendered per release by tools/release/build.sh into the
# valkyrianlabs/homebrew-tap repository as Casks/vaulthalla-desktop.rb:
#   brew install --cask valkyrianlabs/tap/vaulthalla-desktop
cask "vaulthalla-desktop" do
  version "0.14.0"
  sha256 "b5acb2787e5e3b161e085f043a66d1f14591aa137f482b7670222ae7ac53d85b"

  url "https://github.com/valkyrianlabs/vaulthalla-desktop-releases/releases/download/v#{version}/Vaulthalla-#{version}.dmg"
  name "Vaulthalla Desktop"
  desc "Native app for Vaulthalla nodes: administration, files, Finder and AI agents"
  homepage "https://vaulthalla.io/"

  livecheck do
    url "https://github.com/valkyrianlabs/vaulthalla-desktop-releases/releases/latest/download/appcast.xml"
    strategy :sparkle
  end

  # Sparkle updates the app in place; Homebrew leaves upgrades to it.
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Vaulthalla.app"

  # The paired-node registry, settings, the File Provider extension's container and Sparkle's downloads.
  # Device keys stay in the Keychain ("Vaulthalla" items). Finder copies under ~/Library/CloudStorage stay too:
  # they can hold edits that were never uploaded.
  zap trash: [
    "~/Library/Application Scripts/sh.vaulthalla.app.fileprovider",
    "~/Library/Application Scripts/ZG2G6V7GLC.sh.vaulthalla.app",
    "~/Library/Application Support/Vaulthalla",
    "~/Library/Caches/sh.vaulthalla.app",
    "~/Library/Caches/sh.vaulthalla.app.sparkle",
    "~/Library/Containers/sh.vaulthalla.app.fileprovider",
    "~/Library/Group Containers/ZG2G6V7GLC.sh.vaulthalla.app",
    "~/Library/HTTPStorages/sh.vaulthalla.app",
    "~/Library/HTTPStorages/sh.vaulthalla.app.binarycookies",
    "~/Library/Preferences/sh.vaulthalla.app.plist",
    "~/Library/Saved Application State/sh.vaulthalla.app.savedState",
  ]
end
