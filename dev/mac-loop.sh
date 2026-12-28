#!/bin/sh
# Builds Sanguine on this Mac each time a source file changes, and writes down what happened.
#
#   sh dev/mac-loop.sh          keep going until Control-C
#   sh dev/mac-loop.sh --once   one pass, then stop
#
# It only ever runs these: blood pkg lock, check, test, build, and the built app drawing one
# picture off screen. Everything it writes stays in .dev/ inside this folder.
set -u
cd "$(dirname "$0")/.." || exit 1
out=.dev
mkdir -p "$out/home"
if command -v blood >/dev/null 2>&1; then blood=blood
elif [ -x "$HOME/.blood/bin/blood" ]; then blood="$HOME/.blood/bin/blood"
else echo "Blood isn't installed in the usual place (~/.blood/bin)." >&2; exit 1; fi

step() {
  name=$1; shift
  echo "== $name" >> "$out/report.new"
  "$@" >> "$out/report.new" 2>&1
  code=$?
  echo "== $name: exit $code" >> "$out/report.new"
  if [ "$code" -eq 0 ]; then echo "  ok      $name"; else echo "  failed  $name"; fi
  return "$code"
}

pass() {
  { date; uname -mrs; "$blood" --version; } > "$out/report.new" 2>&1
  if { { [ -f package.lock ] && [ ! package.blood -nt package.lock ]; } || step lock "$blood" pkg lock; } && step check "$blood" check && step test "$blood" test; then
    if [ -f src/main.blood ] && step build "$blood" build sanguine.main -o "$out/sanguine"; then
      # A home of its own, so drawing a picture never reads or changes your real settings.
      # `alarm` stops it after 30 seconds if it doesn't stop by itself.
      step picture env HOME="$PWD/$out/home" perl -e 'alarm 30; exec @ARGV' \
        "$PWD/$out/sanguine" --headless-render "$PWD/$out/panel.png" --frames 20
    fi
  fi
  mv "$out/report.new" "$out/report.txt"
}

while :; do
  touch "$out/stamp"
  echo "Building ($(date +%H:%M:%S))"
  pass
  [ "${1:-}" = "--once" ] && exit 0
  echo "Waiting for a change. Control-C stops."
  while [ -z "$(find src native package.blood -newer "$out/stamp" -type f 2>/dev/null | head -n 1)" ]; do sleep 2; done
  sleep 1
done
