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
if profile_state_has python.macos installed_python; then
    profile_run brew uninstall python
fi
if profile_state_has python.macos managed_pip_conf; then
    profile_run rm -f "$HOME/.config/pip/pip.conf"
fi
if profile_state_has python.macos managed_python_zsh; then
    profile_run rm -f "$HOME/.config/zsh/env/python.zsh"
fi
