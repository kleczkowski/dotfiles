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
command -v cargo-binstall >/dev/null 2>&1 || {
    echo 'Install the rust profile first.' >&2
    exit 1
}
for crate in git-delta git-interactive-rebase-tool; do
    binary=${crate#git-}
    if ! command -v "$binary" >/dev/null 2>&1; then
        profile_run cargo binstall --no-confirm --no-fallback --disable-telemetry "$crate"
        [ "$PROFILE_DRY_RUN" = 1 ] || profile_state_add git-extras.ubuntu "installed_${binary//-/_}" true
    fi
done
if ! dpkg-query -W -f='${db:Status-Status}' git-lfs 2>/dev/null | grep -qx installed; then
    profile_run sudo apt-get install -y git-lfs
    [ "$PROFILE_DRY_RUN" = 1 ] || profile_state_add git-extras.ubuntu installed_git_lfs true
fi
target="$HOME/.config/git/extras.conf"
if [ ! -e "$target" ]; then
    if [ "$PROFILE_DRY_RUN" = 1 ]; then
        printf '+ install %s\n' "$target"
    else
        mkdir -p "$(dirname "$target")"
        printf '%s\n' '[core]' 'pager = delta' '[sequence]' 'editor = interactive-rebase-tool' >"$target"
        profile_state_add git-extras.ubuntu managed_git_extras "$target"
    fi
fi
