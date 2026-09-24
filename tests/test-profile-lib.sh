#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT=$(cd "$(dirname "$0")/.." && pwd)
TEST_TMP=$(mktemp -d)
trap 'rm -rf "$TEST_TMP"' EXIT HUP INT TERM

fail() {
    printf 'FAIL: %s\n' "$1" >&2
    exit 1
}

assert_file_contains() {
    grep -Fqx "$2" "$1" >/dev/null || fail "expected $1 to contain $2"
}

assert_file_missing() {
    [ ! -e "$1" ] || fail "expected $1 to be absent"
}

. "$REPO_ROOT/profiles/lib/profile.sh"

PROFILE_STATE_ROOT="$TEST_TMP/state"
profile_state_add rust.macos installed_rustup true
assert_file_contains "$TEST_TMP/state/rust.macos.env" 'installed_rustup=true'

PROFILE_DRY_RUN=1
profile_run touch "$TEST_TMP/created"
assert_file_missing "$TEST_TMP/created"

profile_state_has rust.macos installed_rustup || fail 'expected recorded state'
if profile_state_has rust.macos missing; then
    fail 'expected absent state value to fail'
fi

if profile_state_add rust.macos 'invalid-key' true; then
    fail 'expected invalid state key to fail'
fi

PROFILE_DRY_RUN=1
profile_state_remove rust.macos
assert_file_contains "$TEST_TMP/state/rust.macos.env" 'installed_rustup=true'

printf 'profile library tests passed\n'
