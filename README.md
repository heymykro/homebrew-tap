# heymykro/homebrew-tap

Homebrew casks for my macOS apps.

```sh
brew tap heymykro/tap
brew install --cask luma
```

Or in one line, which taps automatically:

```sh
brew install --cask heymykro/tap/luma
```

## Casks

| Cask | What |
|---|---|
| [`luma`](Casks/luma.rb) | Brightness for every display, from your keyboard — [getluma.app](https://getluma.app) |

## Notes

These apps are ad-hoc signed rather than notarized, so macOS blocks the first
launch. Pass `--no-quarantine` at install time, or clear the flag afterwards
with `xattr -dr com.apple.quarantine "/Applications/<App>.app"`.
