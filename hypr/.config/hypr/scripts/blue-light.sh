#!/usr/bin/env bash
STATE_FILE="/tmp/hyprsunset-active"

if [ -f "$STATE_FILE" ]; then
    hyprctl hyprsunset identity
    rm "$STATE_FILE"
else
    hyprctl hyprsunset temperature 4000
    touch "$STATE_FILE"
fi
