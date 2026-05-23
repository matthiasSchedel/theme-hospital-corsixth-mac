#!/usr/bin/env bash
set -euo pipefail

WIDTH="${1:-1920}"
HEIGHT="${2:-1080}"
FULLSCREEN="${FULLSCREEN:-false}"
CONFIG="${CONFIG:-$HOME/.config/CorsixTH/config.txt}"

mkdir -p "$(dirname "$CONFIG")"
touch "$CONFIG"

set_lua_cfg() {
  local key="$1"
  local value="$2"
  if grep -q "^$key =" "$CONFIG"; then
    perl -0pi -e "s/^\\Q$key\\E = .*/$key = $value/m" "$CONFIG"
  else
    printf '%s = %s\n' "$key" "$value" >> "$CONFIG"
  fi
}

set_lua_cfg width "$WIDTH"
set_lua_cfg height "$HEIGHT"
set_lua_cfg fullscreen "$FULLSCREEN"

echo "Updated $CONFIG for ${WIDTH}x${HEIGHT}, fullscreen=$FULLSCREEN"
