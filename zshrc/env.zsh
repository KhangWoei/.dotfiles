# Import environment from systemd --user (uwsm-managed session)
while read -r line; do
  export "$line"
done < <(systemctl --user show-environment 2>/dev/null)
