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
if ! command -v rustup >/dev/null 2>&1; then
    profile_run bash -c 'curl --proto "=https" --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y'
    [ "$PROFILE_DRY_RUN" = 1 ] || profile_state_add rust.macos installed_rustup true
fi
if ! command -v cargo-binstall >/dev/null 2>&1; then
    profile_run brew install cargo-binstall
    [ "$PROFILE_DRY_RUN" = 1 ] || profile_state_add rust.macos installed_cargo_binstall true
fi
profile_write_file "$HOME/.config/zsh/env/rust.zsh" "[ -f \"\$HOME/.cargo/env\" ] && . \"\$HOME/.cargo/env\""
profile_write_file "$HOME/.cargo/config.toml" $'[net]\ngit-fetch-with-cli = true'
if [[ "$PROFILE_DRY_RUN" != 1 ]]; then
    profile_state_add rust.macos managed_rust_zsh "$HOME/.config/zsh/env/rust.zsh"
    profile_state_add rust.macos managed_cargo_config "$HOME/.cargo/config.toml"
fi
