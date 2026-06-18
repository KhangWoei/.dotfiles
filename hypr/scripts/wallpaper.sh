#!/usr/bin/env bash
set -euo pipefail

WALLPAPER_DIR="$HOME/Documents/Wallpapers"

set_wallpaper() {
  local img="$1"
  if [ -f "$img" ]; then
    awww img "$img"
  fi
}

set_random() {
  local img
  img="$(find "$WALLPAPER_DIR" -type f \( -iname '*.jpg' -o -iname '*.png' -o -iname '*.jpeg' -o -iname '*.gif' -o -iname '*.bmp' \) 2>/dev/null | shuf -n1)"
  if [ -n "$img" ]; then
    set_wallpaper "$img"
  fi
}

wofi_select() {
  local img
  img="$(find "$WALLPAPER_DIR" -type f \( -iname '*.jpg' -o -iname '*.png' -o -iname '*.jpeg' -o -iname '*.gif' -o -iname '*.bmp' \) 2>/dev/null | wofi --show dmenu --prompt "Select wallpaper")"
  if [ -n "$img" ]; then
    set_wallpaper "$img"
  fi
}

case "${1:-}" in
  random)
    set_random
    ;;
  wofi)
    wofi_select
    ;;
  *)
    if [ -n "${1:-}" ]; then
      set_wallpaper "$1"
    else
      echo "Usage: $0 {random|wofi|<path>}"
      exit 1
    fi
    ;;
esac
