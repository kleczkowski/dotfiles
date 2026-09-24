#!/usr/bin/env bash
set -euo pipefail

. "$(dirname "$0")/../lib/profile.sh"
profile_parse_options "$@" || {
    [ "$?" = 2 ] && {
        echo 'Usage: install-macos.sh [--dry-run]'
        exit 0
    }
    exit 1
}
if ! brew list --versions direnv >/dev/null 2>&1; then
    profile_run brew install direnv
    [ "$PROFILE_DRY_RUN" = 1 ] || profile_state_add direnv.macos installed_direnv true
fi
target="$HOME/.config/zsh/env/direnv.zsh"
if [ ! -e "$target" ]; then
    if [ "$PROFILE_DRY_RUN" = 1 ]; then printf '+ install %s\n' "$target"; else
        mkdir -p "$(dirname "$target")"
        cp "$(dirname "$0")/files/direnv.zsh" "$target"
        profile_state_add direnv.macos managed_direnv_zsh "$target"
    fi
fi
