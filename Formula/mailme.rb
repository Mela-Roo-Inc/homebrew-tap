class Mailme < Formula
  desc "Let your agent email you directly in your existing Gmail inbox"
  homepage "https://melarooinc.com/tools/mailme/"
  url "https://github.com/Mela-Roo-Inc/mailme/releases/download/v1.3.1/mailme-1.3.1-macos-universal.zip"
  version "1.3.1"
  sha256 "2ed95999573730b189a94ce7c2042e8a6b069dfbd4fd3c569753bf59d8ea1dc5"
  license "MIT"

  depends_on :macos

  on_macos do
    depends_on macos: :ventura
  end

  # Preserve the Developer ID signature on the notarized universal executable.
  skip_clean "bin/mailme"

  def install
    bin.install "mailme"
    doc.install "INSTALL.md"
  end

  def caveats
    <<~EOS
      Try a local preview with mailme --preview "Hello" > preview.eml
      For insert-only access use mailme setup /path/to/client.json with your own
      Google desktop OAuth client, then mailme login personal. The alternative
      IMAP app password can grant permission to read and send mail.
      Optional integrations are off by default. Use mailme scheduler enable
      or mailme install-skills to opt in. Before uninstalling, run mailme uninstall
      to remove those integrations. Keychain data and queued notes are kept.
      Guide: https://melarooinc.com/tools/mailme/
    EOS
  end

  test do
    assert_match "Mela Roo Inc.", shell_output("#{bin}/mailme --version")
    assert_match "To: preview@example.invalid", shell_output("#{bin}/mailme --preview Hello </dev/null")
  end
end
