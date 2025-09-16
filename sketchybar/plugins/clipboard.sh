#!/usr/bin/env sh

CONFIG_DIR="$HOME/.config/sketchybar"
source "$CONFIG_DIR/colors.sh"

# Get clipboard content (truncated)
CLIPBOARD=$(pbpaste | head -c 30 | tr '\n' ' ')

if [ -z "$CLIPBOARD" ]; then
  LABEL="Empty"
  COLOR=$GREY
else
  LABEL="${CLIPBOARD}..."
  COLOR=$FG1
fi

sketchybar --set clipboard \
  icon=󰅇 \
  icon.color=$BLUE \
  label="$LABEL" \
  label.color=$COLOR