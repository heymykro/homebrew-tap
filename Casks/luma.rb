cask "luma" do
  version "0.2.0-beta.3"
  sha256 "45fbd97d4566559e97ae2d84f35145bd75e4a19f2aa05f0535f8d77cd0819be2"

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

  depends_on macos: :ventura
  # Apple Silicon only: the DDC transport is IOAVService, which does not
  # exist on Intel. An IOFramebuffer backend would be needed there.
  depends_on arch: :arm64

  app "Luma.app"

  uninstall quit: "app.getluma.Luma"

  zap trash: [
    "~/Library/Application Support/Luma",
    "~/Library/Caches/app.getluma.Luma",
    "~/Library/Preferences/app.getluma.Luma.plist",
    "~/Library/Saved Application State/app.getluma.Luma.savedState",
  ]

  # Keep beta.2's identifier-only TCC migration note through beta.3. Later
  # anonymous builds use a safer cdhash identity, which can still need regrant.
  caveats do
    <<~EOS
      Luma is intentionally ad-hoc signed without a Developer ID and is not
      notarized. If macOS blocks it, try to open it once, then use System
      Settings > Privacy & Security > Open Anyway. On older macOS versions,
      Control-click Luma.app in Applications, choose Open, then confirm Open.
      Do not remove quarantine.

      Before replacing 0.2.0-beta.2, remove its old Luma entry from System
      Settings > Privacy & Security > Accessibility, then grant the updated app
      access from its popover. Later updates may need this again if brightness
      keys stop working.

      Luma needs Accessibility for brightness keys and scroll-over-menu-bar.
      Sliders and menus work without it.
    EOS
  end
end
