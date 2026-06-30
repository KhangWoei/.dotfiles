#!/usr/bin/env bash
source "$(dirname "${BASH_SOURCE[0]}")/../lib/shared.sh"

DESTINATION="$CONFIG_HOME/zsh"

echo "Cleaning zsh config -> $DESTINATION"

for item in "$(lib::shared::get_dir "${BASH_SOURCE[0]}")"/*.zsh; do
  lib::shared::unlink "$item" "$DESTINATION/$(basename "$item")"
done

ZSHRC="$HOME/.zshrc"
SOURCE_LINE="source \"$DESTINATION/main.zsh\""
if grep -qF "$SOURCE_LINE" "$ZSHRC" 2>/dev/null; then
  sed -i "\|$SOURCE_LINE|d" "$ZSHRC"
  echo "  cleaned: $ZSHRC"
fi

# Remove pacman plugin symlinks from Oh My Zsh custom plugins
OMZ_PLUGINS="$CONFIG_HOME/oh-my-zsh/custom/plugins"
SYS_PLUGINS="/usr/share/zsh/plugins"
if [ -d "$SYS_PLUGINS" ]; then
  for plugin_dir in "$SYS_PLUGINS"/*/; do
    plugin_name="$(basename "$plugin_dir")"
    lib::shared::unlink "$plugin_dir" "$OMZ_PLUGINS/$plugin_name"
  done
fi

echo "Done."
