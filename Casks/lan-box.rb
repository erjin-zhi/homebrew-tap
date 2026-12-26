cask "lan-box" do
  version "1.1.0"
  sha256 "c2b72555a9919cbd32ee0a125e9e50c6b0e2c19d5280917596ff112a1688160f"

  url "https://github.com/erjin-zhi/lan-box/releases/download/v#{version}/LanBox-#{version}-macOS-universal.zip"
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
