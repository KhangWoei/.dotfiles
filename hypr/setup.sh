#!/usr/bin/env bash

source "$(dirname "${BASH_SOURCE[0]}")/../lib/shared.sh"

MODULE_DIR="$(lib::shared::get_dir "${BASH_SOURCE[0]}")"
DESTINATION="$CONFIG_HOME/hypr"

echo "Configuring hyprland -> $DESTINATION"
mkdir -p "$DESTINATION"

for item in "$MODULE_DIR"/*.conf; do
    lib::shared::link "$item" "$DESTINATION/$(basename "$item")"
done 

