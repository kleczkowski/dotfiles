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
if ! brew list --formula nvm >/dev/null 2>&1; then
    profile_run brew install nvm
    [ "$PROFILE_DRY_RUN" = 1 ] || profile_state_add node.macos installed_nvm true
fi

nvm_prefix=$(brew --prefix nvm)
profile_run bash -c "source \"\$1/nvm.sh\"; nvm install --lts; nvm alias default lts/*" bash "$nvm_prefix"
if [ "$PROFILE_DRY_RUN" != 1 ]; then
    installed_node_version=$(bash -c 'source "$1/nvm.sh"; nvm version lts/*' bash "$nvm_prefix")
    profile_state_add node.macos installed_node_lts "$installed_node_version"
fi
profile_write_file "$HOME/.config/zsh/env/node.zsh" $'export NVM_DIR="$HOME/.nvm"\n[ -s "$(brew --prefix nvm)/nvm.sh" ] && . "$(brew --prefix nvm)/nvm.sh"'
if [ "$PROFILE_DRY_RUN" != 1 ]; then
    profile_state_add node.macos managed_node_zsh "$HOME/.config/zsh/env/node.zsh"
fi
