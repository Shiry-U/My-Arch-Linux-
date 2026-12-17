#!/usr/bin/env bash
# Uso: brightness.sh + 10  ou  brightness.sh - 10
OP="$1"
VAL="$2"

exec 9>/tmp/ddcutil-brightness.lock
flock -n 9 || exit 0

ddcutil --bus=5 setvcp 10 "$OP" "$VAL" &
ddcutil --bus=4 setvcp 10 "$OP" "$VAL" &
wait
