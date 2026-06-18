#!/usr/bin/env bash
echo "  Enabling systemd user service: hyprpolkitagent"
systemctl --user enable --now hyprpolkitagent
