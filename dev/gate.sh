#!/bin/sh
# The one check to run before calling anything finished. People, agents and CI all run this.
#
#   sh dev/gate.sh               version, docs, check, test, lint, build
#   sh dev/gate.sh --pictures    the same, then draw every screen into .dev/shots
set -eu
cd "$(dirname "$0")/.."
if command -v blood >/dev/null 2>&1; then blood=blood
elif [ -x "$HOME/.blood/bin/blood" ]; then blood="$HOME/.blood/bin/blood"
else echo "Blood isn't installed. See https://blood-lang.org" >&2; exit 1; fi
mkdir -p .dev

step() { echo "== $1"; shift; "$@" || { echo "The gate stopped here: $*" >&2; exit 1; }; }

# Every file the agent guide names has to exist, or it sends people the wrong way.
docs() {
  bad=0
  # shellcheck disable=SC2016 # The backquotes are the ones in the text.
  for path in $(grep -ho '`[A-Za-z_./-]*\.\(blood\|md\|sh\|m\|yml\)`' AGENTS.md .agents/skills/*/SKILL.md | tr -d '`' | sort -u); do
    case $path in *x.blood | *x_tests.blood | UPGRADE.md) continue ;; esac
    [ -e "$path" ] || [ -e "src/$path" ] || { echo "An agent guide names $path, which isn't there." >&2; bad=1; }
  done
  return $bad
}

# Style advice is welcome reading but never stops the gate, so only its count is shown.
lint() {
  if "$blood" lint > .dev/lint.txt 2>&1; then tail -n 1 .dev/lint.txt; echo "All of it is in .dev/lint.txt"
  else cat .dev/lint.txt; return 1; fi
}

step version sh dev/version.sh
step docs docs
step check "$blood" check
step test "$blood" test
step lint lint
step build "$blood" build sanguine.main -o .dev/sanguine
if [ "${1:-}" = "--pictures" ]; then
  mkdir -p .dev/shots
  step pictures "$blood" run sanguine.gallery.main -- "$PWD/.dev/shots"
fi
echo "The gate passed."
