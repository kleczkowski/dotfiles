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
if profile_state_has java.macos installed_openjdk; then profile_run brew uninstall openjdk; fi
if profile_state_has java.macos managed_java_zsh; then profile_run rm -f "$HOME/.config/zsh/env/java.zsh"; fi
