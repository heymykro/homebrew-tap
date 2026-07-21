# heymykro/homebrew-tap

Homebrew casks for my macOS apps.

```sh
brew tap heymykro/tap
brew trust heymykro/tap
brew install --cask --no-quarantine luma
```

`brew trust` is not optional. Homebrew 6 refuses to load casks from a
third-party tap until you trust it, and it fails outright rather than
prompting — so without that line the install stops with an error.

`--no-quarantine` is optional but saves a step: these apps are ad-hoc signed
rather than notarized, so macOS blocks the first launch otherwise. You can
clear it afterwards instead:

```sh
xattr -dr com.apple.quarantine "/Applications/Luma.app"
```

## Casks

| Cask | What |
|---|---|
| [`luma`](Casks/luma.rb) | Brightness for every display, from your keyboard — [getluma.app](https://getluma.app) |

## Updating

```sh
brew update && brew upgrade --cask luma
```
