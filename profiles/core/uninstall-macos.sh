#!/usr/bin/env bash
set -euo pipefail
# shellcheck disable=SC1091
. "$(dirname "$0")/../lib/profile.sh"
profile_parse_options "$@" || {
    [ "$?" = 2 ] && {
        echo 'Usage: uninstall-macos.sh [--dry-run] [--yes]'
        exit 0
    }
    exit 1
}
profile_confirm || exit 1
if profile_state_has core.macos installed_clt && [ "$(xcode-select -p)" = /Library/Developer/CommandLineTools ]; then
    profile_run sudo rm -rf /Library/Developer/CommandLineTools
    profile_run sudo pkgutil --forget com.apple.dt.commandlinetools
fi
if profile_state_has core.macos installed_oh_my_zsh; then profile_run rm -rf "$HOME/.oh-my-zsh"; fi
profile_state_remove core.macos
