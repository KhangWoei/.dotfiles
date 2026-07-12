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

  if [ ! -e "$dst" ]; then
      echo "  warn: $dst does not exist, creating"
      mkdir -p "$dst"
  fi

  if [ ! -L "$dst" ]; then
    echo "  warn: $dst already exists it will be overwritten"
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
