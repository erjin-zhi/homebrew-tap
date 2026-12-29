cask "silk" do
  version "0.4.0"
  sha256 "6e448bacee49b857524b4e56194e7a957775877e729b51a9917726f1f6572e7d"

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
