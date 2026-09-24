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
if ! command -v rustup >/dev/null 2>&1; then
    profile_run bash -c 'curl --proto "=https" --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y'
    [ "$PROFILE_DRY_RUN" = 1 ] || profile_state_add rust.ubuntu installed_rustup true
fi
export PATH="$HOME/.cargo/bin:$PATH"
if ! command -v cargo-binstall >/dev/null 2>&1; then
    profile_run bash -c 'curl -L --proto "=https" --tlsv1.2 -sSf https://raw.githubusercontent.com/cargo-bins/cargo-binstall/main/install-from-binstall-release.sh | bash'
    [ "$PROFILE_DRY_RUN" = 1 ] || profile_state_add rust.ubuntu installed_cargo_binstall true
fi
target="$HOME/.config/zsh/env/rust.zsh"
if [ ! -e "$target" ]; then
    if [ "$PROFILE_DRY_RUN" = 1 ]; then printf '+ install %s\n' "$target"; else
        mkdir -p "$(dirname "$target")"
        printf '%s\n' '[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"' >"$target"
        profile_state_add rust.ubuntu managed_rust_zsh "$target"
    fi
fi
