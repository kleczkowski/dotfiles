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
if profile_state_has haskell.ubuntu installed_ghcup; then profile_run ghcup nuke -y; fi
if profile_state_has haskell.ubuntu managed_haskell_zsh; then profile_run rm -f "$HOME/.config/zsh/env/haskell.zsh"; fi
