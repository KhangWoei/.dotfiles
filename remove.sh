#!/usr/bin/env bash
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SUBDIRS=(alacritty environment.d nvim git hypr coding-agents rider ssh tmux zshrc)

remove::usage() {
  echo "Usage: $(basename "$0") [$(IFS='|'; echo "${SUBDIRS[*]}")|all]"
  exit 1
}

remove::run_remove() {
  local subdir="$1"
  local script="$DOTFILES/$subdir/remove.sh"

  if [ ! -f "$script" ]; then
    echo "  warning: no remove.sh found for '$subdir', skipping"
    return
  fi

  bash "$script"
}

ARG="${1:-all}"

case "$ARG" in
  all)
    for subdir in "${SUBDIRS[@]}"; do
      remove::run_remove "$subdir"
    done
    ;;
  alacritty|environment.d|nvim|git|hypr|coding-agents|rider|ssh|tmux|zshrc)
    remove::run_remove "$ARG"
    ;;
  *)
    remove::usage
    ;;
esac
