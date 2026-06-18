#!/usr/bin/env bash
SERVICES_DIR="$(cd "$(dirname "$0")" && pwd)"

for service_dir in "$SERVICES_DIR"/*/; do
  setup_script="$service_dir/setup.sh"
  if [ -f "$setup_script" ]; then
    echo "  Setting up $(basename "$service_dir")"
    bash "$setup_script"
  fi
done
