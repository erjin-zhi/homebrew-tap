cask "tolan" do
  version "1.1.2"
  sha256 "a777400c378f46f61461be186159a9c67c58c52e369f8cf24ae56333f821b99b"

  url "https://github.com/erjin-zhi/lan-box/releases/download/v#{version}/ToLAN-#{version}-macOS-universal.zip"
  name "投篮"
  name "ToLAN"
  desc "LAN file sharing tool with drag-and-drop and QR code browser transfer"
  homepage "https://github.com/erjin-zhi/lan-box"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :tahoe

  app "ToLAN.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/ToLAN.app"],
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
