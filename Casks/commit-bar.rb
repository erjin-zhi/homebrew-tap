cask "commit-bar" do
  version "1.1.0"
  sha256 "e0446b995a8b0604c17c9762dd93b9ab00c3cc1af727bca124d7cf9a074bad18"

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
