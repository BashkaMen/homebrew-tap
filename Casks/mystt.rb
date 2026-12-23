cask "mystt" do
  version "0.1.1"
  sha256 "bea4751c6441aa84758d99476b1ac278c4a073cd22762176273a087881827d56"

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
    Open it and click "Done" in the warning, not "Move to Trash".
    Then click "Open Anyway" in System Settings > Privacy & Security.
  EOS
end
