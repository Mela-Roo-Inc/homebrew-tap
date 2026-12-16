# Mela Roo Homebrew tap

## CSV Peek

[CSV Peek](https://github.com/Mela-Roo-Inc/csv-peek) is a free Mac app for opening, filtering and editing large CSV, TSV and delimited text files locally. Requires macOS 14 or later on Apple silicon or Intel.

The first command trusts only the CSV Peek cask. Skip it if your version of Homebrew has no `trust` command.

```sh
brew trust --cask mela-roo-inc/tap/csv-peek
brew install --cask mela-roo-inc/tap/csv-peek
```

The cask verifies the SHA-256 checksum of the signed and notarized disk image from [GitHub Releases](https://github.com/Mela-Roo-Inc/csv-peek/releases/latest). Run `brew upgrade --cask mela-roo-inc/tap/csv-peek` to update.

## Mailme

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
