#!/usr/bin/env bash

source "$(dirname "${BASH_SOURCE[0]}")/../lib/shared.sh"

MODULE_DIR="$(lib::shared::get_dir "${BASH_SOURCE[0]}")"
CONFIG_DEST="$CONFIG_HOME/hypr"
XDG_DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"

echo "Cleaning hyprland config -> $CONFIG_DEST"
lib::shared::unlink "$MODULE_DIR/hyprland.conf" "$CONFIG_DEST/hyprland.conf"

UWSM_DESKTOP_DEST="$XDG_DATA_HOME/wayland-sessions"
lib::shared::unlink "$MODULE_DIR/hyprland-uwsm.desktop" "$UWSM_DESKTOP_DEST/hyprland-uwsm.desktop"

SCRIPTS_SRC="$MODULE_DIR/scripts"
SCRIPTS_DST="$CONFIG_DEST/scripts"
if [ -d "$SCRIPTS_SRC" ]; then
    lib::shared::unlink "$SCRIPTS_SRC" "$SCRIPTS_DST"
fi

if [ -d "$MODULE_DIR/services" ]; then
    echo "Removing hyprland services"
    bash "$MODULE_DIR/services/remove.sh"
fi
