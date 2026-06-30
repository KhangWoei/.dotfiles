#!/usr/bin/env bash
set -euo pipefail

lib::shared::get_dir() {
  local source_ref="${1:-${BASH_SOURCE[1]}}"
  cd "$(dirname "$source_ref")" && pwd
}

CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"

lib::shared::link() {
  local src="$1"
  local dst="$2"

  if [ -e "$dst" ] && [ ! -L "$dst" ]; then
    echo "  skip: $dst already exists and is not a symlink"
    return
  fi

  ln -sfn "$src" "$dst"
  echo "  linked: $dst -> $src"
}

lib::shared::unlink() {
  local src="$1"
  local dst="$2"

  if [ ! -L "$dst" ]; then
    echo "  skip: $dst is not a symlink"
    return
  fi

  local target
  target="$(readlink "$dst")"
  if [ "$target" != "$src" ]; then
    echo "  skip: $dst points to '$target', not '$src'"
    return
  fi

  rm "$dst"
  echo "  removed: $dst"
}
