# PostMalone

A local, self-contained macOS clipboard manager forked from [Maccy](https://github.com/p0deje/Maccy) (MIT License), rebranded and hardened for offline/workstation use.

## Changes from upstream

- **Rebranded**: Renamed to `PostMalone` with bundle identifier `com.local.postmalone` and isolated local storage (`~/Library/Application Support/PostMalone/Storage.sqlite`).
- **Design & icon refresh**: Custom obsidian-and-gold barbed-wire/compass-star macOS app icon, matching star-clipboard menu bar template icons, warm amber-gold selection theme (`PostyTheme`), serif header, keycap shortcut badges, empty states, recessed preview card with icon metadata, and footer action icons.
- **No auto-updates or telemetry**: Removed Sparkle (`SoftwareUpdater`, `appcast.xml`, `SUFeedURL`, and Sparkle XPC entitlements), `AppStoreReview`, and external links in the About panel.
- **Reduced & pinned dependencies**: Replaced `swift-log` (and transitive `swift-syntax`), `LaunchAtLogin-Modern`, and `SwiftHEXColors` with native macOS APIs (`os.Logger`, `SMAppService`, native hex color parsing). The remaining 5 Swift packages (`Defaults`, `KeyboardShortcuts`, `Sauce`, `Settings`, `fuse-swift`) are pinned to exact commit SHAs in both `project.pbxproj` and `Package.resolved`.
- **Minimised repository**: Removed `Designs/`, `.github/`, `docs/`, linter/translation configs, `MaccyUITests/`, and non-English `.lproj` localizations.
- **Local signing**: Configured for ad-hoc local signing (`CODE_SIGN_IDENTITY = "-"`, `CODE_SIGN_STYLE = Manual`) with no Apple Developer Team required.

## Building & Testing

Requires macOS 14+ (Sonoma) and full Xcode:

```bash
xcodebuild -project PostMalone.xcodeproj -scheme PostMalone -configuration Release build
xcodebuild -project PostMalone.xcodeproj -scheme PostMalone test
```

## Installing from this checkout

`./install` builds the Release app and installs it at `/Applications/PostMalone.app`. It signs with the `PostMalone Local Code Signing` identity when your login keychain has it, so the Accessibility grant survives rebuilds, and ad hoc otherwise. It skips the build when the installed app is already this commit's build; `./install --force` rebuilds anyway. It replaces only a PostMalone app, and quits and reopens a running copy. The Zedsdead setup runs it for you once Xcode is ready.

## Installing via Personal Homebrew Tap

1. On a Mac with full Xcode installed, build and package a release archive and print its SHA-256:
   ```bash
   ./scripts/package-release.sh
   ```
2. Update `version` and `sha256` in [Casks/postmalone.rb](Casks/postmalone.rb) and commit/push.
3. Upload `dist/PostMalone-<version>.app.zip` to a matching GitHub Release (`v<version>`):
   ```bash
   gh release create "v2.8.0" dist/PostMalone-2.8.0.app.zip --title "PostMalone v2.8.0" --notes "Local release build"
   ```
4. Tap and install on your work Mac:
   ```bash
   brew tap yamlcamel/postmalone https://github.com/yamlcamel/Maccy.git
   brew install --cask --no-quarantine yamlcamel/postmalone/postmalone
   ```
   *(Use `--no-quarantine` because the app is ad-hoc locally signed rather than Apple Developer ID notarized. If you rename the GitHub repo from `Maccy` to `PostMalone`, update the URL in `Casks/postmalone.rb` and the `brew tap` command.)*

## License

MIT — see [LICENSE](LICENSE).
