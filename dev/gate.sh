#!/bin/sh
# The one check to run before calling anything finished. People, agents and CI all run this.
#
#   sh dev/gate.sh               version, docs, check, test, lint, build, extensions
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

# What the directory lists has to be readable, and the languages in the app have to be the files.
lists() { .dev/sanguine check --directory directory/extensions.json && sh dev/languages.sh --check; }

# Style advice is welcome reading but never stops the gate, so only its count is shown.
lint() {
  if "$blood" lint > .dev/lint.txt 2>&1; then tail -n 1 .dev/lint.txt; echo "All of it is in .dev/lint.txt"
  else cat .dev/lint.txt; return 1; fi
}

# The examples are what people copy, so they hold to the whole standard. The guide has to name every
# rule, and the schemas editors fetch have to be the ones the checker uses.
extensions() {
  bad=0
  for folder in examples/extensions/*/; do .dev/sanguine check "$folder" --strict || bad=1; done
  for rule in $(.dev/sanguine check --rules | sed 's/^[a-z]* *\([a-z-]*\):.*/\1/'); do
    grep -q "^| \`$rule\` |" docs/EXTENSIONS.md || { echo "docs/EXTENSIONS.md doesn't explain the rule $rule." >&2; bad=1; }
  done
  for part in extension reply; do
    .dev/sanguine check --schema $part | cmp -s - "docs/schema/$part.schema.json" || { echo "docs/schema/$part.schema.json is out of date: .dev/sanguine check --schema $part > docs/schema/$part.schema.json" >&2; bad=1; }
  done
  return $bad
}

step version sh dev/version.sh
step docs docs
step check "$blood" check
step test "$blood" test
step lint lint
step build "$blood" build sanguine.main -o .dev/sanguine
step extensions extensions
step lists lists
if [ "${1:-}" = "--pictures" ]; then
  mkdir -p .dev/shots
  step pictures "$blood" run sanguine.gallery.main -- "$PWD/.dev/shots"
fi
echo "The gate passed."
