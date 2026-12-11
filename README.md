# heymykro/homebrew-tap

Homebrew casks for my macOS apps.

```sh
brew install --cask heymykro/tap/luma
```

The fully qualified name installs and trusts only this cask. Do not run
`brew trust heymykro/tap`: that trusts every current and future item in the tap.

Apple Silicon only (M1 and later), macOS 13 Ventura or newer.

Luma releases are intentionally anonymous: ad-hoc signed without a Developer
ID or Team ID, and not notarized. If macOS blocks the app, try to launch it
once, then use **System Settings → Privacy & Security → Open Anyway**. On older
macOS versions, Control-click Luma.app in Applications, choose **Open**, then
confirm **Open**. Do not remove its quarantine attribute.

Before replacing `0.2.0-beta.2`, remove its legacy Luma entry from **System
Settings → Privacy & Security → Accessibility**, then grant the updated app
access from its popover. Later anonymous updates may also need permission again
if brightness keys stop working.

## Casks

| Cask | What |
|---|---|
| [`luma`](Casks/luma.rb) | Brightness for supported displays, from your keyboard. [getluma.app](https://getluma.app) |

## Updating

```sh
brew update && brew upgrade --cask luma
```

Before uninstalling, disable **Launch at login** in Luma. To remove its cached
state and preferences too, run `brew uninstall --zap --cask luma`, then revoke
Accessibility in System Settings if desired. If an earlier beta asked for your
location, remove Luma from Location Services too.
