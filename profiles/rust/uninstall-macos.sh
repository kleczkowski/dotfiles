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
if profile_state_has rust.macos installed_rustup; then profile_run rustup self uninstall -y; fi
if profile_state_has rust.macos installed_cargo_binstall; then profile_run brew uninstall cargo-binstall; fi
if profile_state_has rust.macos managed_rust_zsh; then profile_run rm -f "$HOME/.config/zsh/env/rust.zsh"; fi
if profile_state_has rust.macos managed_cargo_config; then profile_run rm -f "$HOME/.cargo/config.toml"; fi
profile_state_remove rust.macos
