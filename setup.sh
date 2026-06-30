#!/usr/bin/env bash
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SUBDIRS=(alacritty environment.d nvim git hypr coding-agents rider ssh tmux zshrc)

setup::usage() {
  echo "Usage: $(basename "$0") [$(IFS='|'; echo "${SUBDIRS[*]}")|all]"
  exit 1
}

setup::run_setup() {
  local subdir="$1"
  local script="$DOTFILES/$subdir/setup.sh"

  if [ ! -f "$script" ]; then
    echo "  warning: no setup.sh found for '$subdir', skipping"
    return
  fi

  bash "$script"
}

ARG="${1:-all}"

case "$ARG" in
  all)
    for subdir in "${SUBDIRS[@]}"; do
      setup::run_setup "$subdir"
    done
    ;;
  alacritty|environment.d|nvim|git|hypr|coding-agents|rider|ssh|tmux|zshrc)
    setup::run_setup "$ARG"
    ;;
  *)
    setup::usage
    ;;
esac
