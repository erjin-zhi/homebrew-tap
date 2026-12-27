cask "commit-bar" do
  version "1.0.0"
  sha256 "907bfd95dc5f0e2777f8a6d30eeac3f7fbcff53880878949296a0649fb81b174"

  url "https://github.com/erjin-zhi/commit-bar/releases/download/v#{version}/CommitBar-v#{version}-macOS-arm64.zip"
  name "提交簿"
  name "CommitBar"
  desc "Git activity and trends across repositories in the menu bar"
  homepage "https://github.com/erjin-zhi/commit-bar"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "提交簿.app"

  uninstall quit: "my.commit-bar"

  zap trash: [
    "~/Library/Application Support/CommitBar/Remotes",
    "~/Library/Caches/my.commit-bar",
    "~/Library/Preferences/my.commit-bar.plist",
  ]
end
