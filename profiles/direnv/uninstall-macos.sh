#!/usr/bin/env bash
set -euo pipefail

. "$(dirname "$0")/../lib/profile.sh"
profile_parse_options "$@" || {
    [ "$?" = 2 ] && {
        echo 'Usage: uninstall-macos.sh [--dry-run] [--yes]'
        exit 0
    }
    exit 1
}
profile_confirm || exit 1
if profile_state_has direnv.macos installed_direnv; then profile_run brew uninstall direnv; fi
if profile_state_has direnv.macos managed_direnv_zsh; then profile_run rm -f "$HOME/.config/zsh/env/direnv.zsh"; fi
