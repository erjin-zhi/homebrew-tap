cask "windowpick" do
  version "0.3.1"
  sha256 "da3247a03e7342b8e4941684c24dcf51001ca0e4b1c898d226edb112fba99b4e"

  url "https://github.com/erjin-zhi/windowpick/releases/download/windowpeek-v#{version}/WindowPeek-#{version}-arm64-Installer.dmg"
  name "WindowPick"
  name "Window Peek"
  name "窗见"
  desc "Same-app window thumbnail preview and keyboard switcher"
  homepage "https://github.com/erjin-zhi/windowpick"

  livecheck do
    url :url
    regex(/^windowpeek-v?(\d+(?:\.\d+)+)$/i)
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Window Peek.app"

  uninstall quit: "local.windowpeek.app"

  zap trash: [
    "~/Library/Application Support/local.windowpeek.app",
    "~/Library/Caches/local.windowpeek.app",
    "~/Library/HTTPStorages/local.windowpeek.app",
    "~/Library/Preferences/local.windowpeek.app.plist",
  ]
end
