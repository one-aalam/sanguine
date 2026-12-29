#!/bin/sh
# The twenty busiest programs, as rows. Shows that an extension can be a few lines of shell.
# jq comes with macOS and does the quoting, so no program's name can break the reply.
ps -Aceo pcpu=,pid=,comm= -r 2>/dev/null | head -n 20 | /usr/bin/jq -Rn '{
  items: [
    inputs
    | (. / " " | map(select(. != ""))) as $w
    | { id: $w[1], title: ($w[2:] | join(" ")), accessory: "\($w[0])%", icon: "gauge.with.needle",
        actions: [{ title: "Copy Process Number", type: "copy", value: $w[1] }] }
  ]
}'
