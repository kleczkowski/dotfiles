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
export NVM_DIR="$HOME/.nvm"
if [ ! -d "$NVM_DIR" ]; then
    profile_run bash -c 'curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.3/install.sh | bash'
    [ "$PROFILE_DRY_RUN" = 1 ] || profile_state_add node.ubuntu installed_nvm true
fi
if [ "$PROFILE_DRY_RUN" = 1 ]; then
    printf '+ install Node LTS through nvm\n'
else
    . "$NVM_DIR/nvm.sh"
    nvm install --lts
    nvm alias default 'lts/*'
fi
target="$HOME/.config/zsh/env/node.zsh"
if [ ! -e "$target" ]; then
    if [ "$PROFILE_DRY_RUN" = 1 ]; then printf '+ install %s\n' "$target"; else
        mkdir -p "$(dirname "$target")"
        printf '%s\n' 'export NVM_DIR="$HOME/.nvm"' '[ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"' >"$target"
        profile_state_add node.ubuntu managed_node_zsh "$target"
    fi
fi
