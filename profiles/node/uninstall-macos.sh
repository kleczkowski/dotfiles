#!/usr/bin/env bash
set -euo pipefail
# shellcheck disable=SC1091
. "$(dirname "$0")/../lib/profile.sh"
profile_parse_options "$@" || {
    [ "$?" = 2 ] && {
        echo 'Usage: uninstall-macos.sh [--dry-run] [--yes]'
        exit 0
    }
    exit 1
}
profile_confirm || exit 1
if profile_state_has node.macos installed_node_lts; then
    nvm_prefix=$(brew --prefix nvm)
    node_version=$(profile_state_value node.macos installed_node_lts)
    profile_run bash -c "source \"\$1/nvm.sh\"; nvm uninstall \"\$2\"" bash "$nvm_prefix" "$node_version"
fi
if profile_state_has node.macos installed_nvm; then profile_run brew uninstall nvm; fi
if profile_state_has node.macos managed_node_zsh; then profile_run rm -f "$HOME/.config/zsh/env/node.zsh"; fi
profile_state_remove node.macos
