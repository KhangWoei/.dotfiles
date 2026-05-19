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

  ln -sf "$src" "$dst"
  echo "  linked: $dst -> $src"
}
