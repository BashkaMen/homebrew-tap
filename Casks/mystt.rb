cask "mystt" do
  version "0.1.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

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
