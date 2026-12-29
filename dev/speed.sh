#!/bin/sh
# Builds Sanguine from this folder and times it on this Mac, three times over.
#
#   sh dev/speed.sh
#
# It uses made-up data, opens no window, reads none of your files and never goes online.
# docs/SPEED.md says what is measured. With the app installed there is nothing to build:
# /Applications/Sanguine.app/Contents/MacOS/sanguine speed
set -eu
cd "$(dirname "$0")/.."
if command -v blood >/dev/null 2>&1; then blood=blood
elif [ -x "$HOME/.blood/bin/blood" ]; then blood="$HOME/.blood/bin/blood"
else echo "Blood isn't installed. See https://blood-lang.org" >&2; exit 1; fi
mkdir -p .dev
"$blood" build sanguine.speed.main -o .dev/speed >&2
echo "$(sysctl -n machdep.cpu.brand_string), macOS $(sw_vers -productVersion), $(pmset -g batt | sed -n "s/.*'\(.*\)'.*/\1/p" | head -1)"
code=0
for run in 1 2 3; do echo; echo "== run $run"; .dev/speed || code=1; done
exit $code
