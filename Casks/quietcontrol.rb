# QuietControl personal-tap cask — NOT official homebrew/cask.
#
# QuietControl v1 releases are ad-hoc signed and NOT notarized, so they are not
# eligible for the official homebrew/cask tap (Homebrew 5+ requires Developer ID
# signing and notarization and removes --no-quarantine support). This tap is a
# convenience only and does not bypass Gatekeeper.
#
# Update version/sha256 from the published GitHub Release SHA256SUMS on each
# release (see README.md). livecheck is intentionally omitted while the only
# release is a GitHub pre-release, which :github_latest ignores.

cask "quietcontrol" do
  version "1.0.0-rc.1"
  sha256 "23bfc218e443f5256f6d9392a380133129825d4182d53ca341d58343c40fa8ae"

  url "https://github.com/narendran-kannan/quietcontrol/releases/download/v#{version}/QuietControl-#{version}.dmg"
  name "QuietControl"
  desc "Unofficial menu-bar controller for Bose QuietComfort Ultra headphones and earbuds"
  homepage "https://github.com/narendran-kannan/quietcontrol"

  depends_on macos: ">= :sonoma"

  app "QuietControl.app"

  # The app is an LSUIElement menu-bar app with bundle id
  # io.github.narendran-kannan.quietcontrol. Launch at Login uses
  # SMAppService.mainApp; users should turn it off before uninstalling (see
  # caveats) because there is no cask login_item stanza for SMAppService.
  uninstall quit: "io.github.narendran-kannan.quietcontrol"

  # Paths verified against Sources/ and PRIVACY.md: local JSON settings live in
  # Application Support/QuietControl; widget-snapshot.json normally lives there
  # too, or in the App Group container if an entitled build ever uses it. There
  # are no app-created log files or UserDefaults/Preferences plist keys.
  zap trash: [
    "~/Library/Application Support/QuietControl",
    "~/Library/Group Containers/group.io.github.narendran-kannan.quietcontrol",
  ]

  caveats <<~EOS
    QuietControl is an unofficial, MIT-licensed project and is not affiliated
    with Bose Corporation. Only QC Ultra Headphones Gen 1 (0x4066, firmware
    1.6.7+g6ebabd2) is live-verified; Gen 2 and Earbuds 2 remain unverified.

    This is a PERSONAL TAP cask, NOT official Homebrew. QuietControl v1 releases
    are ad-hoc signed and NOT notarized (no paid Apple Developer certificate),
    so macOS Gatekeeper still applies. Homebrew verifies the pinned DMG
    SHA-256; after installing, open QuietControl and approve it via
    System Settings > Privacy & Security > Open Anyway, or deliberately remove
    quarantine with `xattr -dr com.apple.quarantine /Applications/QuietControl.app`
    only after you trust this release. No --no-quarantine shortcut is provided.
    Do not disable Gatekeeper or SIP.

    Managed/work Macs restricted to App Store and identified ("Known")
    developers disable Open Anyway, so this ad-hoc cask cannot run there.
    Identified developer status requires paid Apple Developer Program
    membership (~US$99/year) with Developer ID signing and notarization (or App
    Store distribution). Ask IT/MDM or wait for a notarized release.

    Homebrew 6+ requires trusting non-official taps/casks. Install with the
    fully qualified name (`brew install --cask narendran-kannan/quietcontrol/quietcontrol`)
    or run `brew trust --cask narendran-kannan/quietcontrol/quietcontrol` after
    tapping. Check current Homebrew docs if your version handles tap trust
    differently.

    Before uninstalling, turn off Launch at Login in QuietControl's footer and
    remove QuietControl from System Settings > General > Login Items if it is
    still listed. Your local settings live under
    ~/Library/Application Support/QuietControl; `brew uninstall --zap --cask quietcontrol`
    removes them.
  EOS
end
