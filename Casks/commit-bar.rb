cask "commit-bar" do
  version "1.1.2"
  sha256 "cf17d0618e08a33548e183add6dec181dc775d66a66a6351abc753d46f0f1adf"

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
