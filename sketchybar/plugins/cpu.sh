#!/usr/bin/env sh

source "$HOME/.config/sketchybar/colors.sh"

CPU_USAGE=$(top -l 2 -n 0 -F | egrep -o ' [0-9]+\.[0-9]+% idle' | tail -1 | awk '{print 100-$1}' | cut -d'%' -f1)
CPU_PERCENT=$(printf "%.0f" $CPU_USAGE)

# Color based on usage - Gruvbox themed
if [ $CPU_PERCENT -gt 80 ]; then
  COLOR=$BRIGHT_RED
elif [ $CPU_PERCENT -gt 50 ]; then
  COLOR=$BRIGHT_YELLOW
else
  COLOR=$BRIGHT_AQUA
fi

sketchybar --set cpu label="${CPU_PERCENT}%" icon.color=$COLOR