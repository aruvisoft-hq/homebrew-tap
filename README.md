# Aruvisoft Homebrew Tap

Official Homebrew tap for [Aruvisoft](https://aruvisoft.in/) macOS apps.

## Available casks

| Cask | Description |
|---|---|
| `aruvisoft-jiggler` | Menu-bar app that keeps your Mac awake without fake mouse movement. |
| `aruvisoft-ottu` | Menu-bar clipboard manager that keeps your secrets out of chat and AI apps. |
| `aruvisoft-meridian` | Menu-bar world clock that plans meetings across time zones. |
| `aruvisoft-thaavu` | Window switcher for ⌘Tab that puts your previous and likely next windows first. |

Future apps will land here as they're released.

Every command below works for any cask in the table: replace `aruvisoft-jiggler` with the cask you want.

## Install

### One-liner (no tap needed up front)

```bash
brew install --cask aruvisoft-hq/tap/aruvisoft-jiggler
```

### Tap first, then install

```bash
brew tap aruvisoft-hq/tap
brew install --cask aruvisoft-jiggler
```

## Upgrade

```bash
brew upgrade --cask aruvisoft-jiggler
```

Or to upgrade every cask from this tap at once:

```bash
brew upgrade --cask $(brew list --cask | grep '^aruvisoft-')
```

## Uninstall

```bash
brew uninstall --cask aruvisoft-jiggler
```

To also remove preferences, caches, and application-support files:

```bash
brew uninstall --cask --zap aruvisoft-jiggler
```

## Contributing

We don't accept community contributions to this tap — it's the
official distribution channel for Aruvisoft apps. For the apps
themselves, see their upstream repos.

## Related links

- Aruvisoft website: https://aruvisoft.in
