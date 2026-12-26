cask "lanmeow" do
  version "0.2.0"
  sha256 "25657f3692ce584483d681964461d7ea86a179c0a210a16a08338cd5bf71058b"

  url "https://github.com/erjin-zhi/LANMeow/releases/download/v#{version}/LANMeow-v#{version}-macOS-arm64.zip"
  name "懒喵 LANMeow"
  name "LANMeow"
  desc "Share local proxy with phones and computers on the same LAN"
  homepage "https://github.com/erjin-zhi/LANMeow"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "懒喵 LANMeow.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/懒喵 LANMeow.app"],
        must_succeed: false,
        print_stderr: false
  end

  uninstall quit: "app.proxybeam.ProxyBeam"

  zap trash: [
    "~/Library/Application Support/app.proxybeam.ProxyBeam",
    "~/Library/Caches/app.proxybeam.ProxyBeam",
    "~/Library/HTTPStorages/app.proxybeam.ProxyBeam",
    "~/Library/Preferences/app.proxybeam.ProxyBeam.plist",
  ]
end
