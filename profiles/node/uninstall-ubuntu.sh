#!/usr/bin/env bash
set -euo pipefail

. "$(dirname "$0")/../lib/profile.sh"
profile_parse_options "$@" || {
    [ "$?" = 2 ] && {
        echo 'Usage: uninstall-ubuntu.sh [--dry-run] [--yes]'
        exit 0
    }
    exit 1
}
profile_confirm || exit 1
if profile_state_has node.ubuntu installed_nvm; then profile_run rm -rf "$HOME/.nvm"; fi
if profile_state_has node.ubuntu managed_node_zsh; then profile_run rm -f "$HOME/.config/zsh/env/node.zsh"; fi
