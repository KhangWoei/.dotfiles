#!/usr/bin/env bash
source "$(dirname "${BASH_SOURCE[0]}")/../lib/shared.sh"
MODULE_DIR="$(lib::shared::get_dir "${BASH_SOURCE[0]}")"

DESTINATION="$HOME"

echo "Configuring rider -> $DESTINATION/.ideavimrc"
lib::shared::link "$MODULE_DIR/.ideavimrc" "$DESTINATION/.ideavimrc"

echo "Done."
