#!/usr/bin/env sh

source "$CONFIG_DIR/colors.sh"

# Get disk usage
DISK_USAGE=$(df -H / | awk 'NR==2 {print $5}' | sed 's/%//')
DISK_AVAILABLE=$(df -H / | awk 'NR==2 {print $4}')

# Dynamic icon and color
if [ $DISK_USAGE -gt 80 ]; then
  COLOR=$RED
  ICON=󰋊
elif [ $DISK_USAGE -gt 60 ]; then
  COLOR=$YELLOW
  ICON=󱛟
else
  COLOR=$GREEN
  ICON=󰋊
fi

sketchybar --set disk \
  icon=$ICON \
  icon.color=$COLOR \
  label="${DISK_AVAILABLE} free"