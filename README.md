# Equero3008/homebrew-tap

Homebrew formulae for my tools.

```bash
brew install equero3008/tap/zehn
```

| Formula | What it is |
|---|---|
| [`zehn`](https://github.com/Equero3008/zehn) | 10-finger touch-typing trainer for the terminal (Apple German ISO/ANSI, German PC and US layouts) · [website](https://www.enrico-kleffmann.com/zehn/) |

## Releasing a new version of zehn

```bash
# in the zehn repo: bump zehn/__init__.py, then
git tag -a vX.Y.Z -m "zehn X.Y.Z" && git push origin main vX.Y.Z
curl -sL https://github.com/Equero3008/zehn/archive/refs/tags/vX.Y.Z.tar.gz | shasum -a 256
# in this repo: update url + sha256 in Formula/zehn.rb, commit, push
brew upgrade zehn
```
