#!/usr/bin/env bash
SYSTEMD_USER_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/systemd/user"
SERVICE_FILE="$SYSTEMD_USER_DIR/awww-daemon.service"

echo "  Disabling systemd user service: awww-daemon"
systemctl --user disable --now awww-daemon 2>/dev/null || true

if [ -L "$SERVICE_FILE" ]; then
  rm "$SERVICE_FILE"
  echo "  Removed: $SERVICE_FILE"
fi
