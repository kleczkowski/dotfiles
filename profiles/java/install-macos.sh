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

if ! brew list --versions openjdk >/dev/null 2>&1; then
    profile_run brew install openjdk
    [ "$PROFILE_DRY_RUN" = 1 ] || profile_state_add java.macos installed_openjdk true
fi
target="$HOME/.config/zsh/env/java.zsh"
if [ ! -e "$target" ]; then
    if [ "$PROFILE_DRY_RUN" = 1 ]; then printf '+ install %s\n' "$target"; else
        mkdir -p "$(dirname "$target")"
        cp "$(dirname "$0")/files/java-macos.zsh" "$target"
        profile_state_add java.macos managed_java_zsh "$target"
    fi
fi
