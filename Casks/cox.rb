cask "cox" do
  version "0.2.0"
  sha256 "d50acef2ec1e98f98c4da73242000ffdce5dc0414b667d14603c7ae098901915"

  url "https://github.com/tennashi/cox/releases/download/v#{version}/Cox-#{version}-arm64.zip"
  name "Cox"
  desc "Run coding agents beside a browser, terminals and your project's changes"
  homepage "https://github.com/tennashi/cox"

  depends_on arch: :arm64
  depends_on :macos

  app "Cox.app"

  zap launchctl: "com.github.tennashi.cox.coxd",
      trash:     [
        "~/Library/Application Support/Cox",
        "~/Library/LaunchAgents/com.github.tennashi.cox.coxd.plist",
      ]

  caveats <<~EOS
    Cox is signed with a certificate of its own, not one from Apple, so
    macOS blocks it the first time it opens. To open it:
      1. Open Cox, and close the message saying it was blocked.
      2. In System Settings, go to Privacy & Security, and click
         "Open Anyway" next to the message about Cox.

    Cox starts agents with npx, so it needs Node.js:
      brew install node
  EOS
end
