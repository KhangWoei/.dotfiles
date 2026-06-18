#!/usr/bin/env bash
echo "  Disabling systemd user service: waybar"
systemctl --user disable --now waybar 2>/dev/null || true
