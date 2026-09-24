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
if profile_state_has java.ubuntu installed_default_jdk; then profile_run sudo apt-get remove -y default-jdk; fi
if profile_state_has java.ubuntu managed_java_zsh; then profile_run rm -f "$HOME/.config/zsh/env/java.zsh"; fi
