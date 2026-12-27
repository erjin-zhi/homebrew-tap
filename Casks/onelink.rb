cask "onelink" do
  version "0.6.0"
  sha256 "f3ae28a3cfdcb084c76b433c0cf192fd35e9198c837385d63c086bf8291fb9ef"

  url "https://github.com/erjin-zhi/OneLink/releases/download/v#{version}/OneLink-v#{version}-macOS-arm64.zip"
  name "唤邻"
  name "OneLink"
  desc "Wake a nearby Mac's display by resting the pointer at the screen edge"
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
end
