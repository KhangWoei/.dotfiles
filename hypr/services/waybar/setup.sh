#!/usr/bin/env bash
echo "  Enabling systemd user service: waybar"
systemctl --user enable --now waybar
