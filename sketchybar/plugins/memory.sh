#!/usr/bin/env sh

source "$HOME/.config/sketchybar/colors.sh"

MEMORY_USAGE=$(memory_pressure | grep "System-wide memory free percentage" | awk '{print 100-$5}' | cut -d'%' -f1)
MEMORY_PERCENT=$(printf "%.0f" $MEMORY_USAGE)

# Color based on usage - Gruvbox themed
if [ $MEMORY_PERCENT -gt 80 ]; then
  COLOR=$BRIGHT_RED
elif [ $MEMORY_PERCENT -gt 60 ]; then
  COLOR=$BRIGHT_YELLOW
else
  COLOR=$BRIGHT_PURPLE
fi

sketchybar --set memory label="${MEMORY_PERCENT}%" icon.color=$COLOR