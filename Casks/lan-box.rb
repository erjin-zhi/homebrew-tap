cask "lan-box" do
  version "1.1.1"
  sha256 "5ecf4cbfa7d684f8a495aff6d37f6882a2aac8451d4e853bcdbb8abb3f69587c"

  url "https://github.com/erjin-zhi/lan-box/releases/download/v#{version}/LanBox-#{version}-macOS-universal.zip"
  name "投篮"
  name "LanBox"
  desc "LAN file sharing tool with drag-and-drop and QR code browser transfer"
  homepage "https://github.com/erjin-zhi/lan-box"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :tahoe

  app "LanBox.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/LanBox.app"],
        must_succeed: false,
        print_stderr: false
  end

  uninstall quit: "app.lanbox.mac"

  zap trash: [
    "~/Library/Application Support/app.lanbox.mac",
    "~/Library/Caches/app.lanbox.mac",
    "~/Library/HTTPStorages/app.lanbox.mac",
    "~/Library/Preferences/app.lanbox.mac.plist",
  ]
end
