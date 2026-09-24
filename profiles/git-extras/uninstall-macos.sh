#!/usr/bin/env bash

set -euo pipefail
# shellcheck disable=SC1091
. "$(dirname "$0")/../lib/profile.sh"

usage() {
    printf '%s\n' 'Usage: uninstall-macos.sh [--dry-run] [--yes] [--help]'
    printf '%s\n' 'Removes only Git extras installed by this profile.'
}

if ! profile_parse_options "$@"; then
    [[ $? == 2 ]] && {
        usage
        exit 0
    }
    exit 1
fi
profile_confirm || exit 1

if profile_state_has git-extras.macos installed_git_delta; then
    profile_run cargo uninstall git-delta
fi
if profile_state_has git-extras.macos installed_interactive_rebase_tool; then
    profile_run cargo uninstall git-interactive-rebase-tool
fi
if profile_state_has git-extras.macos installed_git_lfs; then
    profile_run brew uninstall git-lfs
fi
if profile_state_has git-extras.macos managed_git_extras; then
    profile_run rm -f "$HOME/.config/git/extras.conf"
fi
profile_state_remove git-extras.macos
