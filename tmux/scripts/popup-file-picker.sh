#!/bin/sh

set -eu

if ! command -v fzf >/dev/null 2>&1; then
    printf '%s\n' 'fzf is required for the popup file picker.' >&2
    exit 1
fi

if [ -n "${EDITOR:-}" ]; then
    editor=$EDITOR
else
    editor=hx
fi

if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    file=$(git ls-files --cached --others --exclude-standard | fzf --reverse --height=100% \
        --prompt='Open file> ' --header='Enter: open  Esc: cancel') || exit 0
else
    file=$(find . -type f -not -path './.git/*' | sed 's#^\./##' | fzf --reverse --height=100% \
        --prompt='Open file> ' --header='Enter: open  Esc: cancel') || exit 0
fi

[ -n "$file" ] || exit 0
exec "$editor" "$file"

