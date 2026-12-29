#!/bin/sh
# Writes src/languages.blood from languages/*.json, so the app carries them with it.
#   sh dev/languages.sh            writes it
#   sh dev/languages.sh --check    says whether it is up to date
set -eu
cd "$(dirname "$0")/.."
write() {
  echo '/// Made by `sh dev/languages.sh` from `languages/*.json`. Change those, not this.'
  echo 'namespace sanguine'
  echo
  echo 'pub fn built_in_languages() -> Vec<Offered> {'
  echo '    ['
  for file in languages/*.json; do
    code=$(basename "$file" .json)
    printf '        Offered { code: "%s", text: LANGUAGE_%s }\n' "$code" "$(echo "$code" | tr 'a-z-' 'A-Z_')"
  done
  echo '    ]'
  echo '}'
  for file in languages/*.json; do
    printf '\npriv const LANGUAGE_%s: str = """\n' "$(basename "$file" .json | tr 'a-z-' 'A-Z_')"
    # Blood reads \ and $ inside its own quotes.
    sed -e 's/\\/\\\\/g' -e 's/\$/$$/g' "$file"
    echo '"""'
  done
}
if [ "${1:-}" = "--check" ]; then
  write | cmp -s - src/languages.blood || { echo "src/languages.blood is out of date: sh dev/languages.sh" >&2; exit 1; }
else write > src/languages.blood; fi
