#!/bin/sh
# The twenty busiest programs, as rows. Shows that an extension can be a few lines of shell.
ps -Aceo pcpu=,pid=,comm= -r 2>/dev/null | head -n 20 | awk '
  BEGIN { printf "{\"items\":[" }
  {
    cpu = $1; pid = $2; $1 = ""; $2 = ""; sub(/^ +/, "")
    gsub(/[\\"]/, "\\\\&")
    printf "%s{\"id\":\"%s\",\"title\":\"%s\",\"accessory\":\"%s%%\",\"icon\":\"gauge.with.needle\",\"actions\":[{\"title\":\"Copy Process Number\",\"type\":\"copy\",\"value\":\"%s\"}]}", (NR > 1 ? "," : ""), pid, $0, cpu, pid
  }
  END { print "]}" }
'
