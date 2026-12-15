# Rendered by packaging/homebrew/render-cask.sh from this template; do not edit
# the copy in the tap by hand. `version` is the git tag without its leading v.
# The download lives in the public release repository, not the private source
# repository, so an anonymous `brew install` can fetch it. The app is ad-hoc
# signed and not notarized, so preflight_steps removes the quarantine flag that
# Homebrew applies to the download; without it Gatekeeper would block the app.
cask "lettra" do
  version "0.2.0"
  sha256 "4b3ce6457371ffdb950d1c53803c863142c16576083c78b687834caf4906042a"

  url "https://github.com/xperiments/lettra-bin/releases/download/v#{version}/Lettra-#{version}-universal.dmg",
      verified: "github.com/xperiments/lettra-bin/"
  name "Lettra"
  desc "Pen plotter that writes on already-printed parts"
  homepage "https://github.com/xperiments/lettra-bin"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Homebrew 7 does not run on the app's Big Sur floor, so a minimum-version
  # check here is redundant (Homebrew/OSDependsOn). The app's own
  # LSMinimumSystemVersion still enforces macOS 11.
  depends_on :macos

  app "Lettra.app"

  # Ad-hoc signed, not notarized: strip the flag Gatekeeper would otherwise use.
  preflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/Lettra.app"]
  end

  uninstall quit: "com.lettra.app"

  # Electron scatters more state than a single-window app: the app's own user
  # data, Chromium caches, and the Squirrel staging directory (if an updater is
  # ever wired up). Paths that do not exist are harmless to zap.
  zap trash: [
    "~/Library/Application Support/Lettra",
    "~/Library/Caches/com.lettra.app",
    "~/Library/Caches/com.lettra.app.ShipIt",
    "~/Library/HTTPStorages/com.lettra.app",
    "~/Library/Logs/Lettra",
    "~/Library/Preferences/com.lettra.app.plist",
    "~/Library/Saved Application State/com.lettra.app.savedState",
  ]
end
