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
for package in git zsh vim curl; do
    key="installed_${package//-/_}"
    if profile_state_has core.ubuntu "$key"; then profile_run sudo apt-get remove -y "$package"; fi
done
if profile_state_has core.ubuntu installed_oh_my_zsh; then profile_run rm -rf "$HOME/.oh-my-zsh"; fi
