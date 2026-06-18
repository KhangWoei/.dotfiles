#!/usr/bin/env bash
echo "  Disabling systemd user service: hyprpolkitagent"
systemctl --user disable --now hyprpolkitagent 2>/dev/null || true
