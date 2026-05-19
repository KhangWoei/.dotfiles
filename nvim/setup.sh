#!/usr/bin/env bash
source "$(dirname "${BASH_SOURCE[0]}")/../lib/shared.sh"
MODULE_DIR="$(lib::shared::get_dir "${BASH_SOURCE[0]}")"

DESTINATION="$CONFIG_HOME/nvim"

echo "Configuring nvim -> $DESTINATION"

if [ -e "$DESTINATION" ] && [ ! -L "$DESTINATION" ]; then
  echo "  skip: $DESTINATION already exists and is not a symlink"
  exit 0
fi

ln -sfn "$MODULE_DIR" "$DESTINATION"
echo "  linked: $DESTINATION -> $MODULE_DIR"

echo "Done."
