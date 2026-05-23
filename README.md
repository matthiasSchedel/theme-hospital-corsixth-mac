# Theme Hospital on Apple Silicon Mac

Notes and helper script for running **Theme Hospital** through CorsixTH on an
Apple Silicon Mac.

This is not a fully-playable hospital claim. The verified result is the main
menu rendered in a real macOS window during the r7 orchestrator run.

Tested 2026-05-23 on macOS 15.6.1 Sequoia, M-series Mac, CorsixTH 0.69.2 dmg,
and the free Theme Hospital playable demo from DOS Games Archive.

![CorsixTH Theme Hospital main menu on macOS](screenshots/main-menu.png)

## Status

| Aspect | State |
|---|---|
| Native arm64 app | Working |
| CorsixTH 0.69.2 launch | Working |
| Demo data | Working |
| Main menu rendered | Working |
| Hospital gameplay | Not proven |
| Full original assets | Not included |

## TL;DR

```sh
./scripts/setup.sh /path/to/theme-hospital-demo
open -a CorsixTH
```

The r7 recipe used CorsixTH 0.69.2 dmg plus the free playable demo from DOS
Games Archive.

## Prerequisites

1. Apple Silicon Mac.
2. CorsixTH 0.69.2.
3. Free Theme Hospital playable demo data, or your own Theme Hospital data
   files.

No game assets are included in this repository.

## Install

```sh
./scripts/setup.sh /path/to/theme-hospital-demo
```

The script installs CorsixTH with Homebrew cask when available and copies the
provided data to:

```text
~/Library/Application Support/CorsixTH/Theme Hospital
```

If the cask is unavailable, install CorsixTH 0.69.2 from its dmg and rerun the
data-copy step.

## Fullscreen / native resolution

CorsixTH can start directly in fullscreen at a larger render size:

```sh
./scripts/configure-fullscreen.sh
```

The script updates:

```text
~/.config/corsixth/config.txt
```

with `fullscreen = true`, `width = <width>`, and `height = <height>`. It
detects the first macOS display resolution when possible and falls back to
`1920x1080`. Override with `FULLSCREEN_WIDTH` and `FULLSCREEN_HEIGHT`.

You can also change the same values from the CorsixTH settings menu.

## Known caveats

| Caveat | Current state |
|---|---|
| Gameplay | Not proven beyond the menu in this repo |
| Demo scope | The free demo is not the full game |
| Engine version drift | Retest if CorsixTH changes after 0.69.2 |

## Repo layout

```text
.
|-- LICENSE
|-- README.md
|-- screenshots/
|   `-- main-menu.png
`-- scripts/
    `-- setup.sh
```

## License

MIT for the script and documentation. This repo does not redistribute Theme
Hospital assets or CorsixTH.
