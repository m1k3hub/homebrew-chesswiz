# Homebrew Tap for Chesswiz

Install [Chesswiz](https://chesswizapp.com/) on macOS (Apple Silicon & Intel, macOS 11+):

```bash
brew tap m1k3hub/chesswiz
brew install --cask chesswiz
```

Or in a single command:

```bash
brew install --cask m1k3hub/chesswiz/chesswiz
```

Upgrade later with:

```bash
brew upgrade --cask chesswiz
```

> **Note:** Beta builds are not Apple-notarized yet. On first launch, right-click `Chesswiz.app` in `/Applications` and click **Open** (or run `xattr -dr com.apple.quarantine /Applications/Chesswiz.app`).
