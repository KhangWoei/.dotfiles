#!/usr/bin/env bash
source "$(dirname "${BASH_SOURCE[0]}")/../lib/shared.sh"
MODULE_DIR="$(lib::shared::get_dir "${BASH_SOURCE[0]}")"

echo "Enabling rsyslog user service: rsyslog"
if systemctl is-active --quiet rsyslog; then
    echo "  info: rsyslog already running"
else 
    systemctl enable --now rsyslog.service
fi

echo "Configuring journald"
JOURNALD_DESTINATION="/etc/systemd/journald.conf.d/kae-journald.conf"
lib::shared::link "$MODULE_DIR/journald.conf" "$JOURNALD_DESTINATION"

echo "Configuring rsyslog"
RSYSLOG_DESTINATION="/etc/rsyslog.conf.d/kae-rsyslog.conf"
lib::shared::link "$MODULE_DIR/rsyslog.conf" "$RSYSLOG_DESTINATION"
