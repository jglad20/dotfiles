#!/usr/bin/env sh

CONFIG_DIR="$HOME/.config/sketchybar"
source "$CONFIG_DIR/colors.sh"

# Get brightness level (requires brightness CLI tool)
if command -v brightness &> /dev/null; then
  BRIGHTNESS=$(brightness -l | grep 'brightness' | head -1 | awk '{print int($2 * 100)}')
else
  BRIGHTNESS=50
fi

# Icon based on brightness level
if [ $BRIGHTNESS -gt 75 ]; then
  ICON=󰃠
  COLOR=$YELLOW
elif [ $BRIGHTNESS -gt 50 ]; then
  ICON=󰃟
  COLOR=$YELLOW
elif [ $BRIGHTNESS -gt 25 ]; then
  ICON=󰃝
  COLOR=$ORANGE
else
  ICON=󰃞
  COLOR=$ORANGE
fi

sketchybar --set brightness \
  icon="$ICON" \
  icon.color=$COLOR \
  label="${BRIGHTNESS}%"