#!/usr/bin/env bash
source "$(dirname "${BASH_SOURCE[0]}")/../lib/shared.sh"
MODULE_DIR="$(lib::shared::get_dir "${BASH_SOURCE[0]}")"

DESTINATION="${XDG_CONFIG_HOME:-$HOME}"

echo "Configuring git -> $DESTINATION/.gitconfig"
lib::shared::link "$MODULE_DIR/.gitconfig" "$DESTINATION/.gitconfig"

echo "Done."
