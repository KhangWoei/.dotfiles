#!/usr/bin/env bash
echo "  Disabling systemd user service: mako"
systemctl --user disable --now mako 2>/dev/null || true
