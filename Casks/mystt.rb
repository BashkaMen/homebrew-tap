cask "mystt" do
  version "0.1.0"
  sha256 "621445d54a0bab06c419540dec8f488b978ab972651d4a7afa636466d7d73d8e"

  url "https://github.com/BashkaMen/my-stt/releases/download/v#{version}/MySTT-#{version}.zip"
  name "MySTT"
  desc "Push-to-talk dictation with on-device speech recognition"
  homepage "https://github.com/BashkaMen/my-stt"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "MySTT.app"

  uninstall quit: "com.local.mystt"

  zap trash: [
    "~/.my-stt",
    "~/Library/Preferences/com.local.mystt.plist",
  ]

  caveats <<~EOS
    MySTT is not notarized by Apple, so macOS blocks the first launch.
    Open it once, then click "Open Anyway" in System Settings > Privacy & Security.
    Allow Microphone and Accessibility when macOS asks.
  EOS
end
