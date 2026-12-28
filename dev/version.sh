#!/bin/sh
# Prints the version, after making sure every place that states it agrees.
set -eu
cd "$(dirname "$0")/.."
version=$(sed -n 's/^    version: "\(.*\)"$/\1/p' package.blood)
in_app=$(sed -n 's/^pub const VERSION: str = "\(.*\)"$/\1/p' src/main.blood)
[ -n "$version" ] || { echo "package.blood has no version." >&2; exit 1; }
[ "$version" = "$in_app" ] || { echo "package.blood says $version, but src/main.blood says $in_app." >&2; exit 1; }
grep -q "^## $version\$" CHANGELOG.md || { echo "CHANGELOG.md has no section for $version." >&2; exit 1; }
echo "$version"
