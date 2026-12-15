# Equero3008/homebrew-tap

Homebrew formulae for my tools.

```bash
brew install equero3008/tap/zehn
```

| Formula | What it is |
|---|---|
| [`zehn`](https://github.com/Equero3008/10finger-cli-trainer) | 10-finger touch-typing trainer for the terminal (Apple German, German PC and US layouts) |

## Releasing a new version of zehn

```bash
# in 10finger-cli-trainer: bump zehn/__init__.py, then
git tag -a vX.Y.Z -m "zehn X.Y.Z" && git push origin main vX.Y.Z
curl -sL https://github.com/Equero3008/10finger-cli-trainer/archive/refs/tags/vX.Y.Z.tar.gz | shasum -a 256
# in this repo: update url + sha256 in Formula/zehn.rb, commit, push
brew upgrade zehn
```
