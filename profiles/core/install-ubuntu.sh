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
for package in git zsh vim curl; do
    if ! dpkg-query -W -f='${db:Status-Status}' "$package" 2>/dev/null | grep -qx installed; then
        profile_run sudo apt-get install -y "$package"
        [ "$PROFILE_DRY_RUN" = 1 ] || profile_state_add core.ubuntu "installed_${package//-/_}" true
    fi
done
if [ ! -f "$HOME/.oh-my-zsh/oh-my-zsh.sh" ]; then
    profile_run git clone --depth=1 https://github.com/ohmyzsh/ohmyzsh.git "$HOME/.oh-my-zsh"
    [ "$PROFILE_DRY_RUN" = 1 ] || profile_state_add core.ubuntu installed_oh_my_zsh true
fi
