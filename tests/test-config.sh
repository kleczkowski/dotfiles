#!/bin/sh
set -eu

REPO_ROOT=$(cd "$(dirname "$0")/.." && pwd)
TEST_TMP=$(mktemp -d)
trap 'rm -rf "$TEST_TMP"' EXIT HUP INT TERM

fail() {
    printf 'FAIL: %s\n' "$1" >&2
    exit 1
}

assert_contains() {
    grep -F "$2" "$1" >/dev/null || fail "expected $1 to contain $2"
}

assert_not_contains() {
    if grep -F "$2" "$1" >/dev/null; then
        fail "expected $1 not to contain $2"
    fi
}

chezmoi --source "$REPO_ROOT" execute-template <"$REPO_ROOT/home/dot_gitconfig.tmpl" >"$TEST_TMP/gitconfig"
git config --file "$TEST_TMP/gitconfig" --get alias.s | grep -Fx 'status' >/dev/null
git config --file "$TEST_TMP/gitconfig" --get alias.cm | grep -Fx 'commit -m' >/dev/null
git config --file "$TEST_TMP/gitconfig" --get alias.cma | grep -Fx 'commit -am' >/dev/null
git config --file "$TEST_TMP/gitconfig" --get alias.cam | grep -Fx 'commit -am' >/dev/null
include_path=$(git config --file "$TEST_TMP/gitconfig" --get include.path)
include_path_expected=$(printf '%s/.config/git/extras.conf' \~)
[ "$include_path" = "$include_path_expected" ] || fail 'unexpected Git extras include path'
assert_not_contains "$TEST_TMP/gitconfig" 'git-branch-status'
assert_not_contains "$TEST_TMP/gitconfig" 'origin/master'
assert_not_contains "$TEST_TMP/gitconfig" 'reset --hard'
assert_not_contains "$TEST_TMP/gitconfig" 'rm -r -f'
assert_not_contains "$TEST_TMP/gitconfig" 'wslview'
assert_not_contains "$TEST_TMP/gitconfig" 'windows'

zsh -n "$REPO_ROOT/home/dot_zshenv"
zsh -n "$REPO_ROOT/home/dot_zshrc"
assert_contains "$REPO_ROOT/home/dot_zshenv" "export EDITOR='vim'"
profile_source=". \"\$profile_environment\""
assert_contains "$REPO_ROOT/home/dot_zshenv" "$profile_source"
assert_not_contains "$REPO_ROOT/home/dot_zshrc" 'export EDITOR='
assert_contains "$REPO_ROOT/home/dot_zshrc" 'oh-my-zsh.sh'

printf 'configuration tests passed\n'
