# homebrew-smctl

Unofficial Homebrew Cask tap for [`leaperone/smctl`](https://github.com/leaperone/smctl) using official prebuilt Apple Silicon (`arm64`) binaries — **no Xcode required**.

> **Disclaimer:** This is an unofficial tap. All binaries are downloaded directly from the official [`leaperone/smctl` GitHub Releases](https://github.com/leaperone/smctl/releases) (Apple notarized). Versions are automatically synced via GitHub Actions.

## Install

```bash
brew install --cask meyura/smctl/smctl
```

*(You will be prompted for your password to automatically install the privileged `smctld` daemon.)*

## Upgrade

```bash
brew update && brew upgrade --cask smctl
```

## Uninstall

```bash
brew uninstall --cask smctl
brew untap meyura/smctl
```
