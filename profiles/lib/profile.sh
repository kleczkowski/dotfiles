#!/usr/bin/env bash

set -euo pipefail

PROFILE_DRY_RUN=${PROFILE_DRY_RUN:-0}
PROFILE_YES=${PROFILE_YES:-0}
PROFILE_STATE_ROOT=${PROFILE_STATE_ROOT:-"${XDG_STATE_HOME:-$HOME/.local/state}/dotfiles"}

profile_die() {
    printf '%s\n' "$*" >&2
    return 1
}

profile_parse_options() {
    PROFILE_DRY_RUN=0
    PROFILE_YES=0
    while (($#)); do
        case "$1" in
        --dry-run) PROFILE_DRY_RUN=1 ;;
        --yes) PROFILE_YES=1 ;;
        --help) return 2 ;;
        *)
            profile_die "Unknown option: $1"
            return 1
            ;;
        esac
        shift
    done
}

profile_state_path() {
    case "$1" in
    '' | *[!A-Za-z0-9._-]*)
        profile_die "Invalid profile state name: $1"
        return 1
        ;;
    *) printf '%s/%s.env\n' "$PROFILE_STATE_ROOT" "$1" ;;
    esac
}

profile_state_add() {
    local profile_name=$1 key=$2 value=$3 state_file temp_file
    case "$key" in
    [A-Za-z_]*) ;;
    *)
        profile_die "Invalid state key: $key"
        return 1
        ;;
    esac
    case "$key" in
    *[!A-Za-z0-9_]*)
        profile_die "Invalid state key: $key"
        return 1
        ;;
    esac
    state_file=$(profile_state_path "$profile_name") || return 1
    umask 077
    mkdir -p "$PROFILE_STATE_ROOT"
    temp_file="$state_file.tmp.$$"
    if [[ -f "$state_file" ]]; then
        grep -v "^${key}=" "$state_file" >"$temp_file" || true
    else
        : >"$temp_file"
    fi
    printf '%s=%s\n' "$key" "$value" >>"$temp_file"
    mv "$temp_file" "$state_file"
}

profile_state_has() {
    local state_file
    state_file=$(profile_state_path "$1") || return 1
    [[ -f "$state_file" ]] && grep -q "^${2}=" "$state_file"
}

profile_state_value() {
    local state_file
    state_file=$(profile_state_path "$1") || return 1
    [[ -f "$state_file" ]] || return 1
    awk -F= -v key="$2" '$1 == key { print substr($0, length(key) + 2); exit }' "$state_file"
}

profile_state_remove() {
    local state_file
    state_file=$(profile_state_path "$1") || return 1
    [[ -f "$state_file" ]] || return 0
    if [[ "$PROFILE_DRY_RUN" == 1 ]]; then
        printf '+ rm -f %s\n' "$state_file"
    else
        rm -f "$state_file"
    fi
}

profile_run() {
    if [[ "$PROFILE_DRY_RUN" == 1 ]]; then
        printf '+ '
        printf '%q ' "$@"
        printf '\n'
        return 0
    fi
    "$@"
}

profile_write_file() {
    local destination=$1 content=$2
    if [[ "$PROFILE_DRY_RUN" == 1 ]]; then
        printf '+ write %s\n' "$destination"
        return 0
    fi
    mkdir -p "$(dirname "$destination")"
    printf '%s\n' "$content" >"$destination"
}

profile_confirm() {
    [[ "$PROFILE_YES" == 1 ]] && return 0
    printf 'Type yes to continue: '
    local answer
    read -r answer
    [[ "$answer" == yes ]]
}
