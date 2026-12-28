cask "onelink" do
  version "1.1.0"
  sha256 "fa1d413434b4742b7e577b47038400c5e2d98ef20fdaff72e184eaad3bc9c758"

  url "https://github.com/erjin-zhi/OneLink/releases/download/v#{version}/OneLink-v#{version}-macOS-arm64.zip"
  name "唤邻"
  name "OneLink"
  desc "Wake or lock a paired computer and unlock it with Touch ID"
  homepage "https://github.com/erjin-zhi/OneLink"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "唤邻.app"

  uninstall quit: "app.onelink.wakeneighbor"

  zap trash: [
    "~/Library/Caches/app.onelink.wakeneighbor",
    "~/Library/HTTPStorages/app.onelink.wakeneighbor",
    "~/Library/Preferences/app.onelink.wakeneighbor.plist",
  ]

  caveats <<~EOS
    唤邻使用个人 Apple Development 证书签名，未经 Apple 公证，macOS 可能阻止打开。
    请在两台 Mac 上安装相同版本。锁定与指纹解锁需在目标 Mac 上分别授权，已配对的设备无需重新配对。
    只点亮屏幕无需密码或辅助功能。
  EOS
end
