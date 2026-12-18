# QuietControl Homebrew tap (personal, unofficial)

This is the personal Homebrew tap for
[QuietControl](https://github.com/narendran-kannan/quietcontrol), an unofficial,
MIT-licensed macOS menu-bar controller for Bose QuietComfort Ultra headphones
and earbuds. It is **not affiliated with or endorsed by Bose Corporation**.

> **Not official Homebrew.** This tap is not part of `homebrew/cask`. Official
> Homebrew casks require Developer ID signing and notarization under Homebrew 5+
> policy; QuietControl v1 releases are **ad-hoc signed and NOT notarized** (no
> paid Apple Developer account). Install from this tap only if you understand
> that macOS Gatekeeper still applies.

## Install (v1.0.0-rc.1)

Homebrew 6+ requires explicit trust for non-official taps/casks. The fully
qualified install trusts only this cask:

```sh
brew install --cask narendran-kannan/quietcontrol/quietcontrol
```

Or tap and trust the cask explicitly first:

```sh
brew tap narendran-kannan/quietcontrol
brew trust --cask narendran-kannan/quietcontrol/quietcontrol
brew install --cask quietcontrol
```

Check `brew` documentation if your Homebrew version handles third-party tap
trust differently (Homebrew 5 and earlier predate default tap trust).

## Gatekeeper and verification

- The cask pins the published `QuietControl-1.0.0-rc.1.dmg` SHA-256
  (`23bfc218e443f5256f6d9392a380133129825d4182d53ca341d58343c40fa8ae`);
  Homebrew verifies it during download.
- The DMG and checksums are also published on the
  [v1.0.0-rc.1 GitHub Release](https://github.com/narendran-kannan/quietcontrol/releases/tag/v1.0.0-rc.1)
  with `SHA256SUMS` and install/verify notes.
- macOS still quarantines the download, and the ad-hoc signature is **not
  notarized**. After installing, approve the app via **System Settings →
  Privacy & Security → Open Anyway** (requires an administrator password), or
  after verifying the checksum deliberately run:
  ```sh
  xattr -dr com.apple.quarantine /Applications/QuietControl.app
  ```
- Do **not** disable Gatekeeper or SIP. `--no-quarantine` is deprecated/removed
  in current Homebrew and is not provided by this tap.
- **Managed/work Macs:** if your Mac's MDM/work profile allows only **App Store
  and identified ("Known") developers** (or App Store only), macOS disables the
  Open Anyway override and this ad-hoc cask cannot run. "Identified developer"
  requires paid Apple Developer Program membership (~US$99/year) with a
  Developer ID Application certificate and Apple notarization (or App Store
  distribution); free accounts and individual fee waivers are not available.
  Ask IT/MDM or wait for a notarized release; do not bypass the work profile.
- Only QC Ultra Headphones Gen 1 (`0x4066`, firmware `1.6.7+g6ebabd2`) is
  live-verified; Gen 2 and Earbuds 2 remain unverified.
- Ad-hoc rebuilds change the code identity, so upgrades may require re-granting
  Bluetooth permission and re-toggling Launch at Login.

## Upgrade and uninstall

```sh
brew upgrade --cask quietcontrol
```

Before uninstalling, turn off **Launch at Login** in QuietControl's footer and
remove QuietControl from **System Settings → General → Login Items** if it is
still listed.

```sh
brew uninstall --cask quietcontrol
# also remove local settings:
brew uninstall --zap --cask quietcontrol
```

`--zap` removes `~/Library/Application Support/QuietControl` and the app-group
container path documented in the main repository.

## Maintaining this tap

The canonical template and instructions live in the main repository at
[`packaging/homebrew/`](https://github.com/narendran-kannan/quietcontrol/tree/main/packaging/homebrew).
For each release, update `version` and `sha256` in `Casks/quietcontrol.rb` from
the published `SHA256SUMS`. `livecheck` is intentionally omitted for
`v1.0.0-rc.1` because `:github_latest` ignores GitHub pre-releases; add it when
a stable release exists.

See also: [Releasing](https://github.com/narendran-kannan/quietcontrol/blob/main/docs/RELEASING.md),
[Verifying releases](https://github.com/narendran-kannan/quietcontrol/blob/main/docs/VERIFYING_RELEASES.md),
[Privacy](https://github.com/narendran-kannan/quietcontrol/blob/main/PRIVACY.md).
