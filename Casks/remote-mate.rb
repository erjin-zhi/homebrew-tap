cask "remote-mate" do
  version "2.1.0"
  sha256 "9e21fa1a9dcbd530f2618ab6023bde1e52d41256c44df7c472d9b12c3cf59dad"

  url "https://github.com/erjin-zhi/remote-mate/releases/download/v#{version}/RemoteMate-#{version}-macOS-arm64.dmg"
  name "RemoteMate"
  name "远程伴侣"
  desc "Menu bar tool for anti-sleep, virtual display, and remote network check"
  homepage "https://github.com/erjin-zhi/remote-mate"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "RemoteMate.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/RemoteMate.app"],
        must_succeed: false,
        print_stderr: false
  end

  uninstall quit: "com.remotemate.app"

  zap trash: [
    "~/Library/Application Support/com.remotemate.app",
    "~/Library/Caches/com.remotemate.app",
    "~/Library/HTTPStorages/com.remotemate.app",
    "~/Library/Preferences/com.remotemate.app.plist",
  ]
end
