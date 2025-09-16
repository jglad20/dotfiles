#!/usr/bin/env sh

source "$CONFIG_DIR/colors.sh"

MIC_VOLUME=$(osascript -e 'input volume of (get volume settings)')

if [ "$MIC_VOLUME" -eq 0 ]; then
  sketchybar --set mic icon= icon.color=$RED
else
  sketchybar --set mic icon= icon.color=$GREEN
fi