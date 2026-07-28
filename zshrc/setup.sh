#!/usr/bin/env bash
source "$(dirname "${BASH_SOURCE[0]}")/../lib/shared.sh"
MODULE_DIR="$(lib::shared::get_dir "${BASH_SOURCE[0]}")"

DESTINATION="$CONFIG_HOME/zsh"

echo "Configuring zsh -> $DESTINATION"
mkdir -p "$DESTINATION"

for item in "$MODULE_DIR"/*.zsh; do
  lib::shared::link "$item" "$DESTINATION/$(basename "$item")"
done

# Ensure ~/.zshrc sources main.zsh
ZSHRC="$HOME/.zshrc"
SOURCE_LINE="source \"$DESTINATION/main.zsh\""

if [ ! -f "$ZSHRC" ] || ! grep -qF "$SOURCE_LINE" "$ZSHRC"; then
  echo "$SOURCE_LINE" >> "$ZSHRC"
  echo "  updated: $ZSHRC to source main.zsh"
else
  echo "  skip: $ZSHRC already sources main.zsh"
fi

# Symlink pacman-installed zsh plugins into Oh My Zsh custom plugins
OMZ_PLUGINS="$CONFIG_HOME/oh-my-zsh/custom/plugins"
SYS_PLUGINS="/usr/share/zsh/plugins"
if [ -d "$SYS_PLUGINS" ]; then
  mkdir -p "$OMZ_PLUGINS"
  for plugin_dir in "$SYS_PLUGINS"/*/; do
    plugin_name="$(basename "$plugin_dir")"
    lib::shared::link "$plugin_dir" "$OMZ_PLUGINS/$plugin_name" dir
  done
fi

echo "Done."
