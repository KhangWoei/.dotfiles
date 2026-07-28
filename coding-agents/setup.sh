#!/usr/bin/env bash
source "$(dirname "${BASH_SOURCE[0]}")/../lib/shared.sh"
MODULE_DIR="$(lib::shared::get_dir "${BASH_SOURCE[0]}")"

TOOL="${1:-all}"

coding-agents::setup::usage() {
  echo "Usage: $(basename "$0") [opencode|claude|all]"
  exit 1
}

coding-agents::setup::link() {
  local src="$1"
  local dst="$2"

  if git -C "$MODULE_DIR" check-ignore -q "$src" 2>/dev/null; then
    echo "  skip (gitignored): $(basename "$src")"
    return
  fi

  local type="file"
  [ -d "$src" ] && type="dir"

  lib::shared::link "$src" "$dst" "$type"
}

coding-agents::setup::setup_opencode() {
  local target="$HOME/.config/opencode"

  if [ -L "$target" ]; then
    rm "$target"
    echo "  removed existing symlink: $target"
  fi

  mkdir -p "$target"
  echo "Configuring opencode -> $target"

  for item in "$MODULE_DIR/opencode"/*; do
    coding-agents::setup::link "$item" "$target/$(basename "$item")"
  done

  coding-agents::setup::link "$MODULE_DIR/skills" "$target/skills"
}

coding-agents::setup::setup_claude() {
  local target="$HOME/.claude"
  mkdir -p "$target"
  echo "Configuring claude -> $target"

  for item in "$MODULE_DIR/claude"/*; do
    coding-agents::setup::link "$item" "$target/$(basename "$item")"
  done

  coding-agents::setup::link "$MODULE_DIR/skills" "$target/skills"
}

case "$TOOL" in
  opencode) coding-agents::setup::setup_opencode ;;
  claude)   coding-agents::setup::setup_claude ;;
  all)
      coding-agents::setup::setup_opencode
      coding-agents::setup::setup_claude ;;
  *)        coding-agents::setup::usage ;;
esac

echo "Done."
