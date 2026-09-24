#!/usr/bin/env bash
set -euo pipefail

. "$(dirname "$0")/../lib/profile.sh"
profile_parse_options "$@" || {
    [ "$?" = 2 ] && {
        echo 'Usage: install-ubuntu.sh [--dry-run]'
        exit 0
    }
    exit 1
}

if ! dpkg-query -W -f='${db:Status-Status}' default-jdk 2>/dev/null | grep -qx installed; then
    profile_run sudo apt-get install -y default-jdk
    [ "$PROFILE_DRY_RUN" = 1 ] || profile_state_add java.ubuntu installed_default_jdk true
fi
target="$HOME/.config/zsh/env/java.zsh"
if [ ! -e "$target" ]; then
    if [ "$PROFILE_DRY_RUN" = 1 ]; then printf '+ install %s\n' "$target"; else
        mkdir -p "$(dirname "$target")"
        cp "$(dirname "$0")/files/java-ubuntu.zsh" "$target"
        profile_state_add java.ubuntu managed_java_zsh "$target"
    fi
fi
