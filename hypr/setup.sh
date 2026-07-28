#!/usr/bin/env bash

source "$(dirname "${BASH_SOURCE[0]}")/../lib/shared.sh"

MODULE_DIR="$(lib::shared::get_dir "${BASH_SOURCE[0]}")"
CONFIG_DEST="$CONFIG_HOME/hypr"
XDG_DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"

echo "Configuring hyprland -> $CONFIG_DEST"
mkdir -p "$CONFIG_DEST"
lib::shared::link "$MODULE_DIR/hyprland.conf" "$CONFIG_DEST/hyprland.conf"

UWSM_DESKTOP_DEST="$XDG_DATA_HOME/wayland-sessions"
if [ -f "$MODULE_DIR/hyprland-uwsm.desktop" ]; then
    echo "Installing UWSM desktop file -> $UWSM_DESKTOP_DEST"
    mkdir -p "$UWSM_DESKTOP_DEST"
    lib::shared::link "$MODULE_DIR/hyprland-uwsm.desktop" "$UWSM_DESKTOP_DEST/hyprland-uwsm.desktop"
fi

SCRIPTS_SRC="$MODULE_DIR/scripts"
SCRIPTS_DST="$CONFIG_DEST/scripts"
if [ -d "$SCRIPTS_SRC" ]; then
    echo "Linking scripts -> $SCRIPTS_DST"
    lib::shared::link "$SCRIPTS_SRC" "$SCRIPTS_DST" dir
fi

if [ -d "$MODULE_DIR/services" ]; then
    echo "Setting up hyprland services"
    bash "$MODULE_DIR/services/setup.sh"
fi 

