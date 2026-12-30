cask "cull-desktop" do
  version "0.1.1"
  sha256 "d6f1b2c9555a8455324383095cd576857029a30a230e6cc4e6b66eb48b4840fb"

  url "https://github.com/legostin/cull-desktop/releases/download/v#{version}/Cull-Desktop_#{version}_aarch64.dmg",
      verified: "github.com/legostin/cull-desktop/"
  name "Cull Desktop"
  desc "Disk space map, cleanup and growth tracking"
  homepage "https://legostin.github.io/cull-desktop/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Cull Desktop.app"

  uninstall quit: "app.spacesafer.desktop"

  zap trash: [
    "~/Library/Application Support/app.spacesafer.desktop",
    "~/Library/Caches/app.spacesafer.desktop",
    "~/Library/LaunchAgents/Cull Desktop.plist",
    "~/Library/Preferences/app.spacesafer.desktop.plist",
    "~/Library/WebKit/app.spacesafer.desktop",
  ]
end
