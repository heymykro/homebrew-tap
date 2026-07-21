cask "luma" do
  version "0.1.0-beta.1"
  sha256 "ce7e65c58bd89f76d59012afc57973003077d6aef79ea87c95a32a5c433504bf"

  url "https://github.com/heymykro/luma/releases/download/v#{version}/Luma-#{version}.dmg",
      verified: "github.com/heymykro/luma/"
  name "Luma"
  desc "Menu bar app putting every display's brightness on your keyboard"
  homepage "https://getluma.app/"

  livecheck do
    url :url
    # The default github_latest regex stops at the numeric part, so it read
    # "v0.1.0-beta.1" as 0.1.0 and every audit flagged a version mismatch.
    regex(/^v?(\d+(?:\.\d+)+(?:-beta\.\d+)?)$/i)
    strategy :github_latest
  end

  depends_on macos: :ventura
  # Apple Silicon only: the DDC transport is IOAVService, which does not
  # exist on Intel. An IOFramebuffer backend would be needed there.
  depends_on arch: :arm64

  app "Luma.app"

  zap trash: [
    "~/Library/Application Support/Luma",
    "~/Library/Preferences/app.getluma.Luma.plist",
  ]

  caveats do
    <<~EOS
      Luma is ad-hoc signed rather than notarized, so macOS blocks the first
      launch. Either remove the quarantine flag:

        xattr -dr com.apple.quarantine "/Applications/Luma.app"

      or install with --no-quarantine to skip it up front:

        brew install --cask --no-quarantine luma

      Luma also needs Accessibility to see the brightness keys. Everything
      else works without it.
    EOS
  end
end
