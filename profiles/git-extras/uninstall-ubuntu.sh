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
if profile_state_has git-extras.ubuntu installed_delta; then profile_run cargo uninstall git-delta; fi
if profile_state_has git-extras.ubuntu installed_interactive_rebase_tool; then profile_run cargo uninstall git-interactive-rebase-tool; fi
if profile_state_has git-extras.ubuntu installed_git_lfs; then profile_run sudo apt-get remove -y git-lfs; fi
if profile_state_has git-extras.ubuntu managed_git_extras; then profile_run rm -f "$HOME/.config/git/extras.conf"; fi
