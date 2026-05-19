#!/usr/bin/env bash
source "$(dirname "${BASH_SOURCE[0]}")/../lib/shared.sh"
MODULE_DIR="$(lib::shared::get_dir "${BASH_SOURCE[0]}")"

DESTINATION="$CONFIG_HOME/tmux"

echo "Configuring tmux -> $DESTINATION/tmux.conf"
mkdir -p "$DESTINATION"
lib::shared::link "$MODULE_DIR/tmux.conf" "$DESTINATION/tmux.conf"

echo "Done."
