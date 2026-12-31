cask "cull-desktop" do
  version "0.3.1"
  sha256 "5aeec2000a2d1f25e66d1885b41ba3960376983d47489ffa194da4b515dc0073"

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
