#!/usr/bin/env bash
echo "  Enabling systemd user service: mako"
systemctl --user enable --now mako
