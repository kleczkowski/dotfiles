#!/usr/bin/env bash
set -euo pipefail
# shellcheck disable=SC1091
. "$(dirname "$0")/../lib/profile.sh"
profile_parse_options "$@" || {
    [ "$?" = 2 ] && {
        echo 'Usage: install-macos.sh [--dry-run]'
        exit 0
    }
    exit 1
}
if xcode-select -p >/dev/null 2>&1; then
    echo 'Xcode Command Line Tools are already available.'
else
    profile_run xcode-select --install
    if [ "$PROFILE_DRY_RUN" != 1 ] && xcode-select -p >/dev/null 2>&1; then
        profile_state_add core.macos installed_clt true
    fi
fi
if [ ! -f "$HOME/.oh-my-zsh/oh-my-zsh.sh" ]; then
    profile_run git clone --depth=1 https://github.com/ohmyzsh/ohmyzsh.git "$HOME/.oh-my-zsh"
    [ "$PROFILE_DRY_RUN" = 1 ] || profile_state_add core.macos installed_oh_my_zsh true
fi
