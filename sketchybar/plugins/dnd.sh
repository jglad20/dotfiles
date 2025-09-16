#!/usr/bin/env sh

CONFIG_DIR="$HOME/.config/sketchybar"
source "$CONFIG_DIR/colors.sh"

DND_STATUS=$(defaults read com.apple.controlcenter "NSStatusItem Visible FocusModes" 2>/dev/null)

if [ "$DND_STATUS" = "1" ]; then
  ICON=󰂛
  COLOR=$RED
  LABEL="DND"
else
  ICON=󰂚
  COLOR=$GREEN
  LABEL=""
fi

sketchybar --set dnd \
  icon="$ICON" \
  icon.color=$COLOR \
  label="$LABEL"