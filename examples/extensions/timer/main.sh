#!/bin/sh
# A list whose rows run this program again with a value: the simplest use of "run".
case "$1" in
  *'"action":"wait:'*)
    minutes=$(printf '%s' "$1" | sed -n 's/.*"action":"wait:\([0-9]*\)".*/\1/p')
    [ -n "$minutes" ] || { echo '{"error":"That is not a number of minutes."}'; exit 0; }
    # Left running by itself, so the launcher doesn't wait for it.
    nohup sh -c "sleep $((minutes * 60)); /usr/bin/osascript -e 'display notification \"$minutes min are up\" with title \"Timer\" sound name \"Glass\"'" >/dev/null 2>&1 &
    echo "{\"message\":\"I'll tell you in $minutes min.\"}"
    ;;
  *)
    printf '{"items":['
    comma=
    for minutes in 3 5 10 15 25 45 60; do
      printf '%s{"id":"%s","title":"%s minutes","icon":"timer","actions":[{"title":"Start","type":"run","value":"wait:%s"}]}' "$comma" "$minutes" "$minutes" "$minutes"
      comma=,
    done
    echo ']}'
    ;;
esac
