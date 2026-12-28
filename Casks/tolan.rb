cask "tolan" do
  version "1.1.3"
  sha256 "fe9fdab1d2a7f20dcd354d631d3e2aa4fc75ef4443ad84167e23c4e5f6b15dc7"

  url "https://github.com/erjin-zhi/tolan/releases/download/v#{version}/ToLAN-#{version}-macOS-universal.zip"
  name "投篮"
  name "ToLAN"
  desc "LAN file sharing tool with drag-and-drop and QR code browser transfer"
  homepage "https://github.com/erjin-zhi/tolan"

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
