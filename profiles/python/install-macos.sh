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

if ! brew list --versions python >/dev/null 2>&1; then
    profile_run brew install python
    [ "$PROFILE_DRY_RUN" = 1 ] || profile_state_add python.macos installed_python true
fi
target="$HOME/.config/pip/pip.conf"
if [ ! -e "$target" ]; then
    if [ "$PROFILE_DRY_RUN" = 1 ]; then
        printf '+ install pip configuration at %s\n' "$target"
    else
        mkdir -p "$(dirname "$target")"
        cp "$(dirname "$0")/files/pip.conf" "$target"
        profile_state_add python.macos managed_pip_conf "$target"
    fi
fi
zsh_target="$HOME/.config/zsh/env/python.zsh"
if [ ! -e "$zsh_target" ]; then
    if [ "$PROFILE_DRY_RUN" = 1 ]; then
        printf '+ install %s\n' "$zsh_target"
    else
        mkdir -p "$(dirname "$zsh_target")"
        cp "$(dirname "$0")/files/python.zsh" "$zsh_target"
        profile_state_add python.macos managed_python_zsh "$zsh_target"
    fi
fi
