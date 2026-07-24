cask "luma" do
  version "0.2.0-beta.2"
  sha256 "09cedf1064873534c75ec29bb7be28bad41d1d0a1991b667ec922ee780c9e471"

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
      launch. Clear the quarantine flag once:

        xattr -dr com.apple.quarantine "/Applications/Luma.app"

      Luma also needs Accessibility to see the brightness keys. Everything
      else works without it.
    EOS
  end
end
