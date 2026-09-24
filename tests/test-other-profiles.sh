#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT=$(cd "$(dirname "$0")/.." && pwd)
TEST_TMP=$(mktemp -d)
trap 'rm -rf "$TEST_TMP"' EXIT HUP INT TERM

fail() {
    printf 'FAIL: %s\n' "$1" >&2
    exit 1
}

assert_contains() {
    grep -Fq "$2" "$1" || fail "expected $1 to contain $2"
}

run_dry() {
    local script=$1
    local output
    output=$(HOME="$TEST_TMP/home" PROFILE_STATE_ROOT="$TEST_TMP/state" bash "$script" --dry-run)
    [ ! -e "$TEST_TMP/home" ] || fail "$script changed HOME during --dry-run"
    printf '%s\n' "$output"
}

for script in "$REPO_ROOT"/profiles/{core,rust,node,git-extras,python,java,haskell,direnv}/install-ubuntu.sh; do
    case "$script" in
    *git-extras*)
        mock_bin="$TEST_TMP/mock-bin"
        mkdir -p "$mock_bin"
        printf '#!/usr/bin/env bash\nexit 0\n' >"$mock_bin/cargo-binstall"
        chmod +x "$mock_bin/cargo-binstall"
        output=$(PATH="$mock_bin:$PATH" HOME="$TEST_TMP/home" PROFILE_STATE_ROOT="$TEST_TMP/state" bash "$script" --dry-run)
        ;;
    *) output=$(run_dry "$script") ;;
    esac
    [ -n "$output" ] || fail "$script produced no dry-run plan"
done

for script in "$REPO_ROOT"/profiles/{core,rust,node,git-extras,python,java,haskell,direnv}/uninstall-ubuntu.sh; do
    output=$(HOME="$TEST_TMP/home" PROFILE_STATE_ROOT="$TEST_TMP/state" bash "$script" --dry-run --yes)
    [ ! -e "$TEST_TMP/home" ] || fail "$script changed HOME during dry-run uninstall"
    [ -z "$output" ] || fail "$script tried to uninstall without owned state"
done

python_output=$(run_dry "$REPO_ROOT/profiles/python/install-ubuntu.sh")
assert_contains <(printf '%s\n' "$python_output") 'python3-venv'
if printf '%s\n' "$python_output" | grep -Eq 'apt-get (remove|purge).*python3($| )'; then
    fail 'Ubuntu Python profile attempted to remove system Python'
fi

. "$REPO_ROOT/profiles/lib/profile.sh"
PROFILE_STATE_ROOT="$TEST_TMP/owned-state"
profile_state_add python.ubuntu installed_python3_venv true
python_uninstall=$(HOME="$TEST_TMP/home" PROFILE_STATE_ROOT="$PROFILE_STATE_ROOT" bash "$REPO_ROOT/profiles/python/uninstall-ubuntu.sh" --dry-run --yes)
assert_contains <(printf '%s\n' "$python_uninstall") 'apt-get remove -y python3-venv'
if printf '%s\n' "$python_uninstall" | grep -Eq 'python3($| )'; then
    fail 'Ubuntu Python uninstaller attempted to remove system Python'
fi

profile_state_add haskell.ubuntu installed_ghcup true
haskell_uninstall=$(HOME="$TEST_TMP/home" PROFILE_STATE_ROOT="$PROFILE_STATE_ROOT" bash "$REPO_ROOT/profiles/haskell/uninstall-ubuntu.sh" --dry-run --yes)
assert_contains <(printf '%s\n' "$haskell_uninstall") 'ghcup nuke -y'

mkdir -p "$TEST_TMP/home/.config/pip"
printf 'user-managed\n' >"$TEST_TMP/home/.config/pip/pip.conf"
existing_pip=$(HOME="$TEST_TMP/home" PROFILE_STATE_ROOT="$TEST_TMP/state" bash "$REPO_ROOT/profiles/python/install-ubuntu.sh" --dry-run)
if printf '%s\n' "$existing_pip" | grep -Fq 'install pip configuration'; then
    fail 'Python profile would overwrite an existing pip configuration'
fi

printf 'other profile tests passed\n'
