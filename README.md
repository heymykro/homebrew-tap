# heymykro/homebrew-tap

Homebrew casks for my macOS apps.

```sh
brew trust heymykro/tap && brew install --cask heymykro/tap/luma
```

`brew trust` is not optional. Homebrew 6 refuses to load casks from a
third-party tap until you trust it, and it fails outright rather than
prompting, so without that line the install stops with an error. Installing by
full name taps automatically, which is why there is no separate `brew tap`.

Apple Silicon only (M1 and later), macOS 13 Ventura or newer.

These apps are ad-hoc signed rather than notarized, so macOS blocks the first
launch. Clear the quarantine flag once:

```sh
xattr -dr com.apple.quarantine "/Applications/Luma.app"
```

## Casks

| Cask | What |
|---|---|
| [`luma`](Casks/luma.rb) | Brightness for every display, from your keyboard. [getluma.app](https://getluma.app) |

## Updating

```sh
brew update && brew upgrade --cask luma
```
