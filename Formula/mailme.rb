class Mailme < Formula
  desc "Put notes and agent reports directly into your own Gmail inbox"
  homepage "https://melarooinc.com/tools/mailme/"
  url "https://github.com/Mela-Roo-Inc/mailme/releases/download/v1.3.0/mailme-1.3.0-macos-universal.zip"
  version "1.3.0"
  sha256 "f4824b961761d192a9d686702c8587140d25306125e026897ae88a6beb0bb5ab"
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
      Connect your own account with mailme imap personal or your own OAuth client.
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
