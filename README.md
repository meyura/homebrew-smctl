# homebrew-smctl

Unofficial Homebrew Cask tap for [`leaperone/smctl`](https://github.com/leaperone/smctl) using official prebuilt Apple Silicon (`arm64`) binaries — **no Xcode required**.

> **Disclaimer:** This is an unofficial tap. All binaries are downloaded directly from the official [`leaperone/smctl` GitHub Releases](https://github.com/leaperone/smctl/releases) (Apple notarized). Versions are automatically synced via GitHub Actions.

## Install

```bash
brew install --cask meyura/smctl/smctl
```

After installing or upgrading, register or restart the privileged `smctld` daemon:

```bash
sudo smctl daemon install
```

## Upgrade

```bash
brew update && brew upgrade --cask smctl
sudo smctl daemon install
```

## Uninstall

```bash
brew uninstall --cask smctl
brew untap meyura/smctl
```
