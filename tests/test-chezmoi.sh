#!/bin/sh
set -eu

REPO_ROOT=$(cd "$(dirname "$0")/.." && pwd)
managed=$(chezmoi --source "$REPO_ROOT" managed --path-style source-relative --include files)

printf '%s\n' "$managed" | grep -Fx 'dot_gitconfig.tmpl' >/dev/null
printf '%s\n' "$managed" | grep -Fx 'dot_zshenv' >/dev/null
if printf '%s\n' "$managed" | grep -q 'dot_cargo\|dot_config/pip\|.chezmoiscripts'; then
    printf 'unexpected managed installer or language configuration\n' >&2
    exit 1
fi
