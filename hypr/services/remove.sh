#!/usr/bin/env bash
SERVICES_DIR="$(cd "$(dirname "$0")" && pwd)"

for service_dir in "$SERVICES_DIR"/*/; do
  remove_script="$service_dir/remove.sh"
  if [ -f "$remove_script" ]; then
    echo "  Removing $(basename "$service_dir")"
    bash "$remove_script"
  fi
done
