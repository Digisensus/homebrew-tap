cask "digisensus-recorder" do
  version "1.6.0,116"
  sha256 "c4686fe1f83df59374f198ece24d8d02a09bf212f27a3bed322d40d335ca4daa"

  url "https://recorder.digisensus.com/v1/app/releases/#{version.csv.second}/dmg"
  name "Digisensus Recorder"
  desc "Call recorder with transcripts and AI meeting notes"
  homepage "https://digisensus.com/call-recorder-mac/"

  livecheck do
    url "https://recorder.digisensus.com/v1/app/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64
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
