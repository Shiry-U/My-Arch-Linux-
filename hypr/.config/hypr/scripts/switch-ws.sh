#!/usr/bin/env bash

cur=$(hyprctl activeworkspace -j | jq '.id')

if [ "$cur" -ge 1 ] && [ "$cur" -le 5 ]; then
  min=1; max=5
elif [ "$cur" -ge 6 ] && [ "$cur" -le 8 ]; then
  min=6; max=8
elif [ "$cur" -ge 9 ] && [ "$cur" -le 10 ]; then
  min=9; max=10
else
  exit
fi

if [ "$1" = "next" ]; then
  nxt=$((cur+1))
  [ "$nxt" -gt "$max" ] && nxt=$min
else
  nxt=$((cur-1))
  [ "$nxt" -lt "$min" ] && nxt=$max
fi

hyprctl dispatch "hl.dsp.focus({ workspace = \"$nxt\" })"
