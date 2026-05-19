#!/usr/bin/env bash
source "$(dirname "${BASH_SOURCE[0]}")/../lib/shared.sh"
MODULE_DIR="$(get_dir "${BASH_SOURCE[0]}")"

DESTINATION="$HOME"

echo "Configuring rider -> $DESTINATION/.ideavimrc"
link "$MODULE_DIR/.ideavimrc" "$DESTINATION/.ideavimrc"

echo "Done."
