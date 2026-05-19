#!/usr/bin/env bash

source "$(dirname "${BASH_SOURCE[0]}")/../lib/shared.sh"

MODULE_DIR="$(lib::shared::get_dir "${BASH_SOURCE[0]}")"
DESTINATION="$CONFIG_HOME/environment.d"

echo "Configuring environment.d -> $DESTINATION"
mkdir -p "$DESTINATION"

for item in "$MODULE_DIR"/*.conf; do
    lib::shared::link "$item" "$DESTINATION/$(basename "$item")"
done 

