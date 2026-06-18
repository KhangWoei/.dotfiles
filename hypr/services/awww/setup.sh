#!/usr/bin/env bash
SERVICE_DIR="$(cd "$(dirname "$0")" && pwd)"
SYSTEMD_USER_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/systemd/user"
mkdir -p "$SYSTEMD_USER_DIR"
echo "  Linking systemd user service: awww-daemon"
ln -sf "$SERVICE_DIR/awww-daemon.service" "$SYSTEMD_USER_DIR/awww-daemon.service"
systemctl --user daemon-reload
systemctl --user enable --now awww-daemon
