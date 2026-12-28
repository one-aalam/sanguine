#!/bin/sh
# Prints one version's section of the changelog: sh dev/notes.sh VERSION
set -eu
cd "$(dirname "$0")/.."
notes=$(awk -v want="## $1" '$0 == want { on = 1; next } /^## / { on = 0 } on' CHANGELOG.md)
[ -n "$notes" ] || { echo "CHANGELOG.md says nothing about $1." >&2; exit 1; }
printf '%s\n' "$notes"
