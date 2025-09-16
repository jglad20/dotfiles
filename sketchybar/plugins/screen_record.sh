#!/usr/bin/env sh

CONFIG_DIR="$HOME/.config/sketchybar"
source "$CONFIG_DIR/colors.sh"

# Check if screen recording is active
if pgrep -x "ScreenFloat" > /dev/null || pgrep -x "QuickTime Player" > /dev/null; then
  RECORDING=true
elif ps aux | grep -v grep | grep "screencapture" > /dev/null; then
  RECORDING=true
else
  RECORDING=false
fi

if [ "$RECORDING" = true ]; then
  sketchybar --set screen_record \
    icon=󰻂 \
    icon.color=$RED \
    label="REC" \
    label.color=$RED \
    drawing=on
else
  sketchybar --set screen_record \
    drawing=off
fi