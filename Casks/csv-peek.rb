cask "csv-peek" do
  version "1.2.2"
  sha256 "c12f0b3e3c7d0d26541fa79cf751c13300c3aa29c25ede3f9d4cc9f3be9ac069"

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
