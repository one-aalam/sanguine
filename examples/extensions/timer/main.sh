#!/bin/sh
# A list whose rows run this program again with a value: the simplest use of "run".
action=$(printf '%s' "$1" | /usr/bin/jq -r '.action // ""')
case "$action" in
  "")
    /usr/bin/jq -n '{ items: [
      (3, 5, 10, 15, 25, 45, 60)
      | { id: "\(.)", title: "\(.) minutes", icon: "timer", actions: [{ title: "Start", type: "run", value: "wait:\(.)" }] }
    ] }'
    ;;
  wait:[1-9] | wait:[1-9][0-9])
    minutes=${action#wait:}
    # Left running by itself, so the launcher doesn't wait for it.
    nohup sh -c "sleep $((minutes * 60)); /usr/bin/osascript -e 'display notification \"$minutes min are up\" with title \"Timer\" sound name \"Glass\"'" >/dev/null 2>&1 &
    /usr/bin/jq -n --arg minutes "$minutes" '{ message: "I'\''ll tell you in \($minutes) min." }'
    ;;
  *) /usr/bin/jq -n '{ error: "That is not a number of minutes." }' ;;
esac
