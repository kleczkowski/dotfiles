#!/usr/bin/env bash

set -euo pipefail

REPO_ROOT=$(cd "$(dirname "$0")/.." && pwd)
TEST_TMP=$(mktemp -d)
trap 'rm -rf "$TEST_TMP"' EXIT HUP INT TERM
MOCK_BIN="$TEST_TMP/bin"
mkdir -p "$MOCK_BIN"

fail() {
    printf 'FAIL: %s\n' "$1" >&2
    exit 1
}
assert_contains() { grep -F -- "$2" "$1" >/dev/null || fail "expected $1 to contain $2"; }

for command_name in brew cargo rustup cargo-binstall xcode-select git sudo pkgutil; do
    cat >"$MOCK_BIN/$command_name" <<EOF
#!/usr/bin/env bash
printf '%s %s\\n' '$command_name' "\$*" >> "\$PROFILE_TEST_LOG"
case '$command_name' in
  brew) [[ "\$1" == list ]] && exit 1 ;;
  xcode-select) [[ "\$1" == -p ]] && exit 1 ;;
esac
exit 0
EOF
    chmod +x "$MOCK_BIN/$command_name"
done

export HOME="$TEST_TMP/home" PROFILE_STATE_ROOT="$TEST_TMP/state" PROFILE_TEST_LOG="$TEST_TMP/log"
export PATH="$MOCK_BIN:/usr/bin:/bin"

"$REPO_ROOT/profiles/rust/install-macos.sh"
[[ -f "$HOME/.cargo/config.toml" ]] || fail 'Rust profile did not create Cargo config'
assert_contains "$HOME/.cargo/config.toml" 'git-fetch-with-cli = true'

if ! "$REPO_ROOT/profiles/git-extras/install-macos.sh"; then
    fail 'Git extras profile installation failed'
fi
assert_contains "$PROFILE_TEST_LOG" 'cargo binstall --no-confirm --no-fallback --disable-telemetry git-delta'
[[ -f "$HOME/.config/git/extras.conf" ]] || fail 'Git extras config missing'

"$REPO_ROOT/profiles/git-extras/uninstall-macos.sh" --yes
[[ ! -e "$HOME/.config/git/extras.conf" ]] || fail 'Git extras config was not removed'

"$REPO_ROOT/profiles/node/install-macos.sh" --dry-run >"$TEST_TMP/node-dry-run"
[[ ! -e "$HOME/.config/zsh/env/node.zsh" ]] || fail 'dry-run changed Node configuration'
assert_contains "$TEST_TMP/node-dry-run" 'write'
assert_contains "$TEST_TMP/node-dry-run" '--lts'

printf 'profile script tests passed\n'
