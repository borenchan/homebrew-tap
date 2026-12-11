# homebrew-tap

Homebrew tap for [borenchan](https://github.com/borenchan)'s projects. One tap, multiple formulas — new projects get added here over time.

## Install

```sh
# sdkm — cross-platform SDK version manager (https://github.com/borenchan/sdkmate)
brew install borenchan/tap/sdkm
```

The one-command install auto-taps this repository and trusts only the formula being installed.

## Formulas

| Formula | Project | Platforms |
|:---|:---|:---|
| `sdkm` | [sdkmate](https://github.com/borenchan/sdkmate) | macOS (arm64 / x86_64), Linux (arm64 / x86_64, static musl) |

## Notes on sdkm

- Prebuilt binaries from GitHub Releases (no source build).
- `SDKM_HOME` defaults to `$(brew --prefix)/var/sdkm` so installed SDKs survive `brew upgrade`. Set your own `SDKM_HOME` to override.
- After install, run `sdkm init` once to set up PATH / shell integration.
- Upgrade via `brew upgrade sdkm` (not `sdkm self update`).
- GUI (`sdkm-gui`) is not packaged yet; use the desktop archive from Releases if you need it.

## Maintaining

Formulas live in `Formula/`. On a new upstream release: bump `version`, `url`s and `sha256`s, then commit & push. Automation may be added later.