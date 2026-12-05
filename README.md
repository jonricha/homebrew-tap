# Homebrew Tap for SnapHaven

Official Homebrew tap for [SnapHaven](https://snaphaven.app) and other tools by `@jonricha`.

## Install SnapHaven Server

### Option 1: Background Service (Headless Formula)

Installs the `snaphaven-server` CLI and manages it as a macOS `launchd` background service via `brew services`:

```bash
brew install jonricha/tap/snaphaven-server
brew services start snaphaven-server
```

Once running, open the Web Dashboard at `http://localhost:50005`.

### Option 2: Menu Bar App (Cask)

Installs **SnapHaven Server.app** into `/Applications`:

```bash
brew install --cask jonricha/tap/snaphaven-server
```

If macOS Gatekeeper blocks opening the app on first launch, clear the quarantine flag:

```bash
xattr -cr "/Applications/SnapHaven Server.app"
open "/Applications/SnapHaven Server.app"
```

## Updating

```bash
brew update
brew upgrade snaphaven-server
```
