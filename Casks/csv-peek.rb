cask "csv-peek" do
  version "1.2.0"
  sha256 "75d0c0e7b0b4a049f7faace45531c7f8f45b9ec3fd4f1bcb0cec3b46fccfe255"

  url "https://github.com/Mela-Roo-Inc/csv-peek/releases/download/v#{version}/csv-peek-#{version}-macos-universal.dmg"
  name "CSV Peek"
  desc "View, filter and edit large CSV and TSV files locally"
  homepage "https://github.com/Mela-Roo-Inc/csv-peek"

  depends_on macos: ">= :sonoma"

  app "CSV Peek.app"

  zap trash: [
    "~/Library/Preferences/com.melaroo.csvpeek.plist",
    "~/Library/Saved Application State/com.melaroo.csvpeek.savedState",
  ]
end
