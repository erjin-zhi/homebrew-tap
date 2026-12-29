cask "commit-bar" do
  version "1.1.1"
  sha256 "cdd9d0585c353bb5e9f1fc1f348b48860a9ff032f2fff0dd4695dba72e165104"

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
