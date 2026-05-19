#!/usr/bin/env bash
source "$(dirname "${BASH_SOURCE[0]}")/../lib/shared.sh"
MODULE_DIR="$(get_dir "${BASH_SOURCE[0]}")"

TOOL="${1:-all}"

usage() {
  echo "Usage: $(basename "$0") [opencode|claude|all]"
  exit 1
}

_link() {
  local src="$1"
  local dst="$2"

  if git -C "$MODULE_DIR" check-ignore -q "$src" 2>/dev/null; then
    echo "  skip (gitignored): $(basename "$src")"
    return
  fi

  link "$src" "$dst"
}

setup_opencode() {
  local target="$HOME/.config/opencode"

  if [ -L "$target" ]; then
    rm "$target"
    echo "  removed existing symlink: $target"
  fi

  mkdir -p "$target"
  echo "Configuring opencode -> $target"

  for item in "$MODULE_DIR/opencode"/*; do
    _link "$item" "$target/$(basename "$item")"
  done

  _link "$MODULE_DIR/skills" "$target/skills"
}

setup_claude() {
  local target="$HOME/.claude"
  mkdir -p "$target"
  echo "Configuring claude -> $target"

  for item in "$MODULE_DIR/claude"/*; do
    _link "$item" "$target/$(basename "$item")"
  done

  _link "$MODULE_DIR/skills" "$target/skills"
}

case "$TOOL" in
  opencode) setup_opencode ;;
  claude)   setup_claude ;;
  all)
      setup_opencode
      setup_claude ;;
  *)        usage ;;
esac

echo "Done."
