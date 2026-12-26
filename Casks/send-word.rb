cask "send-word" do
  version "0.2.1"
  sha256 "24c520a11828a036ac08872d56cd5969b39ca281e4f6e11a92ed27508ac6be50"

  url "https://github.com/erjin-zhi/send-word/releases/download/v#{version}/send-word-#{version}.zip"
  name "SendWord"
  name "捎信"
  desc "Forward system notifications and AI coding agent replies via webhooks"
  homepage "https://github.com/erjin-zhi/send-word"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "SendWord.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/SendWord.app"],
        must_succeed: false,
        print_stderr: false
  end

  uninstall quit: "com.oie0um.notify-relay"

  zap trash: [
    "~/Library/Application Support/com.oie0um.notify-relay",
    "~/Library/Caches/com.oie0um.notify-relay",
    "~/Library/HTTPStorages/com.oie0um.notify-relay",
    "~/Library/Preferences/com.oie0um.notify-relay.plist",
  ]
end
