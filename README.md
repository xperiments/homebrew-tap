# xperiments/homebrew-tap

[Homebrew](https://brew.sh) casks for apps by [@xperiments](https://github.com/xperiments).

This tap is for **Lettra**, a pen plotter that writes on already-printed parts. The application source is private; its release binaries are published publicly at [xperiments/lettra-bin](https://github.com/xperiments/lettra-bin). The cask, `lettra`, appears with the first tagged release.

## Install

```sh
brew install --cask xperiments/tap/lettra
```

The full name is doing real work. `<user>/tap` resolves to the repository
`https://github.com/<user>/homebrew-tap`, so this line taps `xperiments/tap` on demand. On
Homebrew 6.0.0 and later a non-official tap is untrusted, and a fully qualified install
[trusts only that cask](https://docs.brew.sh/Tap-Trust) — not the whole tap. Use the three-part
name; a bare `brew install --cask lettra` is not enough.

Lettra needs macOS 11 Big Sur or later — Electron 33's floor, enforced by the app's
`LSMinimumSystemVersion`. The cask declares `depends_on :macos`; Homebrew 7 itself does not
run on Big Sur, so a minimum-version stanza there would be redundant and fails `brew audit`.

## Upgrade and uninstall

```sh
brew upgrade --cask lettra
brew uninstall --cask lettra
brew uninstall --cask --zap lettra   # also removes Lettra's caches, logs and preferences
```

The cask deliberately has no `auto_updates`, so Homebrew is the update channel: every release
publishes a new disk image and bumps `version` and `sha256` in `Casks/lettra.rb`.

## Gatekeeper

Lettra is **ad-hoc signed and not notarized**. The cask removes the quarantine flag from the staged app in `preflight_steps` so the app opens without a Gatekeeper prompt; `spctl -a -vvv -t exec` will therefore report `rejected`, and that is expected in this mode.

This is a temporary bridge while there is no Developer ID certificate. It deliberately bypasses Gatekeeper, which Homebrew's security policy discourages, and a future notarized release will remove the preflight and restore the normal check. Verify a download against the SHA-256 asset on the Release page if you want assurance beyond this tap.

## The cask is generated, not hand-edited

`Casks/lettra.rb` is written by Lettra's release workflow (the source repository is private)
from the template `packaging/homebrew/Casks/lettra.rb.template`, rendered with
`packaging/homebrew/render-cask.sh`. Every release renders the whole file again from that
template — version, checksum, URL and all — and the first release creates it.

So **edits made in this repository are overwritten**. Change the template in the source repository
instead.

## How this repository is maintained

`README.md` and the files under `.github/` are generated from `packaging/homebrew/` in the
(private) source repository by `bootstrap.sh`, which can be re-run to update them. They are not
edited by hand.

`Casks/` is different: it belongs to the release workflow. The tap is bootstrapped *before* the
first release, when `Casks/` is still empty, and `.github/workflows/audit.yml` detects that and
skips the style and audit checks with a notice until a cask exists — so the bootstrap push is
green.

## Issues

Report problems with Lettra or its cask in
[xperiments/lettra-bin](https://github.com/xperiments/lettra-bin/issues).
