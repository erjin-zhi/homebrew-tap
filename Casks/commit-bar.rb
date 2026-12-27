cask "commit-bar" do
  version "1.0.1"
  sha256 "34eb3a0d4390173e43ca6ad2cb058a112a666ed4162a982893f13713ad5f6bae"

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
