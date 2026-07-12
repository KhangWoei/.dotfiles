#!/usr/bin/env bash
source "$(dirname "${bash_source[0]}")/../lib/shared.sh"
module_dir="$(lib::shared::get_dir "${bash_source[0]}")"

echo "Disabling rsyslog user service: rsyslog"
if systemctl is-active --quiet rsyslog; then
    systemctl disable --now rsyslog.service
else 
    echo "  info: rsyslog not running"
fi

echo "Removing journald configuration"
JOURNALD_DESTINATION="/etc/systemd/journald.conf.d/kae-journald.conf"
lib::shared::unlink "$MODULE_DIR/journald.conf" "$JOURNALD_DESTINATION"

echo "Removing rsyslog configuration"
RSYSLOG_DESTINATION="/etc/rsyslog.conf.d/kae-rsyslog.conf"
lib::shared::unlink "$MODULE_DIR/rsyslog.conf" "$RSYSLOG_DESTINATION"
