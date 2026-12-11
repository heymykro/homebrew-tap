cask "luma" do
  version "0.3.0"
  sha256 "23388ef911c5b39ad1703085bf8307c4f839052f50eac4c8de6348e31fd85e31"

  url "https://github.com/heymykro/luma/releases/download/v#{version}/Luma-#{version}.dmg",
      verified: "github.com/heymykro/luma/"
  name "Luma"
  desc "Menu bar brightness controls for supported displays"
  homepage "https://getluma.app/"

  livecheck do
    url :url
    # The default github_latest regex stops at the numeric part, so it read
    # "v0.1.0-beta.1" as 0.1.0 and every audit flagged a version mismatch.
    regex(/^v?(\d+(?:\.\d+)+(?:-beta\.\d+)?)$/i)
    strategy :github_latest
  end

  # Apple Silicon only: the DDC transport is IOAVService, which does not
  # exist on Intel. An IOFramebuffer backend would be needed there.
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Luma.app"

  uninstall quit: "app.getluma.Luma"

  zap trash: [
    "~/Library/Application Support/Luma",
    "~/Library/Caches/app.getluma.Luma",
    "~/Library/HTTPStorages/app.getluma.Luma",
    "~/Library/Preferences/app.getluma.Luma.plist",
    "~/Library/Saved Application State/app.getluma.Luma.savedState",
  ]

  # Keep the 0.2.0-beta.2 migration note for 0.3.0; later anonymous builds use a
  # cdhash identity, which can still need a regrant.
  caveats do
    <<~EOS
      Luma is intentionally ad-hoc signed without a Developer ID and is not
      notarized. If macOS blocks it, try to open it once, then use System
      Settings > Privacy & Security > Open Anyway. On older macOS versions,
      Control-click Luma.app in Applications, choose Open, then confirm Open.
      Do not remove quarantine.

      Updating from 0.2.0-beta.2: remove its old Luma entry from System
      Settings > Privacy & Security > Accessibility, then grant the updated app
      access from its panel. If an earlier Luma left Night Shift on or on a
      schedule, turn both off in System Settings > Displays > Night Shift.

      Luma needs Accessibility for brightness keys and scroll-over-menu-bar.
      Sliders and menus work without it.
    EOS
  end
end
