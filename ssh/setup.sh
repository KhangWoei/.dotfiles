#!/usr/bin/env bash
source "$(dirname "${BASH_SOURCE[0]}")/../lib/shared.sh"

TARGET="${XDG_CONFIG_HOME:-$HOME}/ssh"

echo "Setting up SSH"
echo "  linking ~/.ssh -> $TARGET"
mkdir -p "$(dirname "$TARGET")"
lib::shared::link "$TARGET" "$HOME/.ssh" dir

echo "  Enabling systemd user service: ssh-agent"
systemctl --user enable --now ssh-agent

echo "Done."
