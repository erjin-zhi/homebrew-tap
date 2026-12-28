cask "silk" do
  version "0.3.4"
  sha256 "d1798ef0fe4c6410ab838eff91c4359f9159efe460136f36e39113954919ff52"

  url "https://github.com/erjin-zhi/silk/releases/download/v#{version}/Silk-#{version}.zip"
  name "Silk"
  desc "Native Markdown viewer and editor"
  homepage "https://github.com/erjin-zhi/silk"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Silk.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Silk.app"],
        must_succeed: false,
        print_stderr: false
  end

  uninstall quit: "com.erjinzhi.silk"

  zap trash: [
    "~/Library/Application Support/com.erjinzhi.silk",
    "~/Library/Application Support/Silk",
    "~/Library/Caches/com.erjinzhi.silk",
    "~/Library/HTTPStorages/com.erjinzhi.silk",
    "~/Library/Preferences/com.erjinzhi.silk.plist",
  ]
end
