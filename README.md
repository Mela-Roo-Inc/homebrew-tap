# Mela Roo Homebrew tap

**Let your agent email you without creating a new inbox or Mailme account.** With your own Google OAuth desktop client, Mailme can insert messages without permission to read existing mail. The optional app password can allow reading and sending.

Install [Mailme](https://github.com/Mela-Roo-Inc/mailme) on macOS 13 or later. The formula downloads the signed, notarized universal binary from GitHub Releases and checks its SHA-256 digest.

```sh
brew install mela-roo-inc/tap/mailme
mailme --preview "Local preview" > preview.eml
brew test mela-roo-inc/tap/mailme
```

Follow the [Mailme guide](https://melarooinc.com/tools/mailme/) to connect your inbox. Scheduling and agent integration are optional.

Upgrade with `brew upgrade mela-roo-inc/tap/mailme`. Before removing, review any pending messages, log out of accounts you no longer need, then run `mailme uninstall` and `brew uninstall mailme`. Keychain items and queued notes are retained. See [data removal](https://github.com/Mela-Roo-Inc/mailme/blob/main/SECURITY.md#data-removal) for complete cleanup.

[MIT license](LICENSE) · [Mela Roo Inc.](https://melarooinc.com/tools/)
