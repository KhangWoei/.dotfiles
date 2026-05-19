#!/usr/bin/env bash
source "$(dirname "${BASH_SOURCE[0]}")/../lib/shared.sh"
MODULE_DIR="$(get_dir "${BASH_SOURCE[0]}")"

DESTINATION="${XDG_CONFIG_HOME:-$HOME/.config}"

echo "Configuring alacritty -> $DESTINATION/alacritty/alacritty.toml"
link "$MODULE_DIR/alacritty.toml" "$DESTINATION/alacritty/alacritty.toml"

echo "Done."
