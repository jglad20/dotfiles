#!/usr/bin/env sh

CONFIG_DIR="$HOME/.config/sketchybar"
source "$CONFIG_DIR/colors.sh"

# Check if Shazam is running
if pgrep -x "Shazam" > /dev/null; then
  ICON=󰝚
  COLOR=$BLUE
  LABEL="Listening..."
else
  ICON=󰝚
  COLOR=$GREY
  LABEL=""
fi

sketchybar --set shazam \
  icon="$ICON" \
  icon.color=$COLOR \
  label="$LABEL"