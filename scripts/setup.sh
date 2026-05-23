#!/usr/bin/env bash
set -euo pipefail

if ! command -v brew >/dev/null 2>&1; then
  echo "Homebrew is required: https://brew.sh" >&2
  exit 1
fi

brew install --cask corsixth || {
  echo "CorsixTH cask install failed. Install CorsixTH 0.69.2 dmg manually, then rerun with data path." >&2
}

if [[ $# -gt 0 ]]; then
  src="$1"
  dest="$HOME/Library/Application Support/CorsixTH/Theme Hospital"
  if [[ ! -d "$src" ]]; then
    echo "Demo/game data directory not found: $src" >&2
    exit 1
  fi
  mkdir -p "$dest"
  rsync -a "$src"/ "$dest"/
  echo "Copied Theme Hospital data to $dest"
else
  echo "Install/copy the free playable demo from DOS Games Archive, then launch CorsixTH."
fi
