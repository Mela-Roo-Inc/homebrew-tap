cask "csv-peek" do
  version "1.2.1"
  sha256 "9f489be735681171b1a88e98aa1c4e591b8457cc181ad3077e894f4048cefa55"

  url "https://github.com/Mela-Roo-Inc/csv-peek/releases/download/v#{version}/csv-peek-#{version}-macos-universal.dmg"
  name "CSV Peek"
  desc "View, filter and edit large CSV and TSV files locally"
  homepage "https://github.com/Mela-Roo-Inc/csv-peek"

  depends_on macos: :sonoma

  app "CSV Peek.app"

  zap trash: [
    "~/Library/Preferences/com.melaroo.csvpeek.plist",
    "~/Library/Saved Application State/com.melaroo.csvpeek.savedState",
  ]
end
