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
export PATH="$HOME/.ghcup/bin:$PATH"
if ! command -v ghcup >/dev/null 2>&1; then
    profile_run bash -c 'curl --proto "=https" --tlsv1.2 -sSf https://get-ghcup.haskell.org | BOOTSTRAP_HASKELL_NONINTERACTIVE=1 BOOTSTRAP_HASKELL_MINIMAL=1 sh'
    [ "$PROFILE_DRY_RUN" = 1 ] || profile_state_add haskell.ubuntu installed_ghcup true
fi
for tool in 'ghc recommended --set' 'cabal latest --set' 'hls recommended --set' 'stack latest --set'; do
    read -r name version set_default <<<"$tool"
    profile_run ghcup install "$name" "$version" "$set_default"
done
target="$HOME/.config/zsh/env/haskell.zsh"
if [ ! -e "$target" ]; then
    if [ "$PROFILE_DRY_RUN" = 1 ]; then printf '+ install %s\n' "$target"; else
        mkdir -p "$(dirname "$target")"
        cp "$(dirname "$0")/files/haskell.zsh" "$target"
        profile_state_add haskell.ubuntu managed_haskell_zsh "$target"
    fi
fi
