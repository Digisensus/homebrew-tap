cask "digisensus-recorder" do
  version "1.5.0,115"
  sha256 "a89b8d40d916e87ed1c1899a76c60666a0e2d43fdd52faaee5e0d1b051636d40"

  url "https://recorder.digisensus.com/v1/app/releases/#{version.csv.second}/dmg"
  name "Digisensus Recorder"
  desc "Call recorder with transcripts and AI meeting notes"
  homepage "https://digisensus.com/call-recorder-mac/"

  livecheck do
    url "https://recorder.digisensus.com/v1/app/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Digisensus Recorder.app"

  uninstall quit: "com.digisensus.recorder"

  zap trash: [
    "~/Library/Application Support/Digisensus Recorder",
    "~/Library/Caches/com.digisensus.recorder",
    "~/Library/HTTPStorages/com.digisensus.recorder",
    "~/Library/Preferences/com.digisensus.recorder.plist",
    "~/Library/Saved Application State/com.digisensus.recorder.savedState",
  ]
end
