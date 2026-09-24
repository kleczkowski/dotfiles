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
if profile_state_has direnv.ubuntu installed_direnv; then profile_run sudo apt-get remove -y direnv; fi
if profile_state_has direnv.ubuntu managed_direnv_zsh; then profile_run rm -f "$HOME/.config/zsh/env/direnv.zsh"; fi
