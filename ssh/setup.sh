#!/usr/bin/env bash
source "$(dirname "${BASH_SOURCE[0]}")/../lib/shared.sh"

TARGET="${XDG_CONFIG_HOME:-$HOME}/ssh"

echo "Setting up SSH"
echo "  linking ~/.ssh -> $TARGET"
mkdir -p "$(dirname "$TARGET")"
lib::shared::link "$TARGET" "$HOME/.ssh" 

echo "  Enabling systemd user service: ssh-agent"
systemctl --user enable --now ssh-agent

echo "Done."
