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
command -v cargo-binstall >/dev/null 2>&1 || {
    echo 'Install the rust profile first.' >&2
    exit 1
}
if ! command -v delta >/dev/null 2>&1; then
    profile_run cargo binstall --no-confirm --no-fallback --disable-telemetry git-delta
    [ "$PROFILE_DRY_RUN" = 1 ] || profile_state_add git-extras.macos installed_git_delta true
fi
if ! command -v interactive-rebase-tool >/dev/null 2>&1; then
    profile_run cargo binstall --no-confirm --no-fallback --disable-telemetry git-interactive-rebase-tool
    [ "$PROFILE_DRY_RUN" = 1 ] || profile_state_add git-extras.macos installed_interactive_rebase_tool true
fi
if ! brew list --formula git-lfs >/dev/null 2>&1; then
    profile_run brew install git-lfs
    [ "$PROFILE_DRY_RUN" = 1 ] || profile_state_add git-extras.macos installed_git_lfs true
fi
profile_write_file "$HOME/.config/git/extras.conf" $'[core]\npager = delta\n[sequence]\neditor = interactive-rebase-tool'
[ "$PROFILE_DRY_RUN" = 1 ] || profile_state_add git-extras.macos managed_git_extras "$HOME/.config/git/extras.conf"
