cask "cull-desktop" do
  version "0.3.0"
  sha256 "e3583a564280f2325e28060bf3878aab27a006f098d9a47d1e09b92163a31712"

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
