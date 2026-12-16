# Homebrew Tap for krusty

Source-built Homebrew formula for [krusty](https://github.com/GT020/krusty), a
native Kubernetes desktop client. Building on the user's machine avoids
Gatekeeper issues with downloaded, unnotarized macOS binaries.

## Install

```sh
brew tap GT020/krusty
brew install krusty
```

Or in one command:

```sh
brew install GT020/krusty/krusty
```

The formula installs the `krusty` CLI binary and, on macOS, a local
`krusty.app` bundle. Launch it with:

```sh
open "$(brew --prefix krusty)/krusty.app"
```

Because the app is compiled locally, it is not quarantined by Gatekeeper.

## Notes

- Requires Homebrew and the Xcode Command Line Tools on macOS.
- `rust` is installed as a build dependency if needed.
- The formula targets the latest release tag. New krusty releases require
  updating `url` and `sha256` in `Formula/krusty.rb`.
- `brew install --HEAD krusty` builds from the current `main` branch.
