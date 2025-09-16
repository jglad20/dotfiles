#!/usr/bin/env sh

# Toggle zen mode - hide all items except clock
ZEN_MODE=$(sketchybar --query default | jq -r '.drawing')

if [ "$ZEN_MODE" = "on" ]; then
  # Enter zen mode
  sketchybar --set '/.*/' drawing=off
  sketchybar --set clock drawing=on
  sketchybar --set calendar drawing=on icon.drawing=off
else
  # Exit zen mode
  sketchybar --set '/.*/' drawing=on
fi