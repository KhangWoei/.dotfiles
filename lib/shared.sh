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
  local type="${3:-file}"  # "file" or "dir"

  if [[ "$type" != "file" && "$type" != "dir" ]]; then
    echo "  error: type must be 'file' or 'dir', got '$type'"
    return 1
  fi

  # ln -sfn silently links *inside* an existing real directory instead of
  # replacing it, so a real (non-symlink) dst must be removed explicitly.
  if [[ -e "$dst" && ! -L "$dst" ]]; then
    echo "  warn: $dst already exists and is not a symlink, it will be overwritten"
    if [[ "$type" = "dir" ]]; then
      rm -rf "$dst"
    else
      rm -f "$dst"
    fi
  fi

  local parent
  parent="$(dirname "$dst")"
  if [[ ! -d "$parent" ]]; then
    mkdir -p "$parent"
  fi

  ln -sfn "$src" "$dst"
  echo "  linked: $dst -> $src"
}

lib::shared::unlink() {
  local src="$1"
  local dst="$2"

  if [[ ! -L "$dst" ]]; then
    echo "  skip: $dst is not a symlink"
    return
  fi

  local target
  target="$(readlink "$dst")"
  if [[ "$target" != "$src" ]]; then
    echo "  skip: $dst points to '$target', not '$src'"
    return
  fi

  rm "$dst"
  echo "  removed: $dst"
}
