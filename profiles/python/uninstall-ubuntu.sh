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
if profile_state_has python.ubuntu installed_python3_venv; then
    profile_run sudo apt-get remove -y python3-venv
fi
if profile_state_has python.ubuntu managed_pip_conf; then
    profile_run rm -f "$HOME/.config/pip/pip.conf"
fi
if profile_state_has python.ubuntu managed_python_zsh; then
    profile_run rm -f "$HOME/.config/zsh/env/python.zsh"
fi
