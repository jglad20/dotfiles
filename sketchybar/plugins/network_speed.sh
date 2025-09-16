#!/usr/bin/env sh

CONFIG_DIR="$HOME/.config/sketchybar"
source "$CONFIG_DIR/colors.sh"

# Get network statistics
UPBYTES=$(netstat -ibn | grep -e "en0" | awk '{print $10}' | head -1)
DOWNBYTES=$(netstat -ibn | grep -e "en0" | awk '{print $7}' | head -1)

# Cache file to store previous values
CACHE="/tmp/network_speed_cache"

if [ -f "$CACHE" ]; then
  PREV=$(cat "$CACHE")
  PREV_UP=$(echo $PREV | cut -d' ' -f1)
  PREV_DOWN=$(echo $PREV | cut -d' ' -f2)
  
  # Calculate speed (bytes per second)
  UP_SPEED=$(( ($UPBYTES - $PREV_UP) / 2 ))
  DOWN_SPEED=$(( ($DOWNBYTES - $PREV_DOWN) / 2 ))
  
  # Convert to human readable
  if [ $UP_SPEED -gt 1048576 ]; then
    UP_LABEL="$(( $UP_SPEED / 1048576 ))MB/s"
  elif [ $UP_SPEED -gt 1024 ]; then
    UP_LABEL="$(( $UP_SPEED / 1024 ))KB/s"
  else
    UP_LABEL="${UP_SPEED}B/s"
  fi
  
  if [ $DOWN_SPEED -gt 1048576 ]; then
    DOWN_LABEL="$(( $DOWN_SPEED / 1048576 ))MB/s"
  elif [ $DOWN_SPEED -gt 1024 ]; then
    DOWN_LABEL="$(( $DOWN_SPEED / 1024 ))KB/s"
  else
    DOWN_LABEL="${DOWN_SPEED}B/s"
  fi
else
  UP_LABEL="0B/s"
  DOWN_LABEL="0B/s"
fi

echo "$UPBYTES $DOWNBYTES" > "$CACHE"

sketchybar --set network_speed \
  icon=󰓅 \
  icon.color=$BLUE \
  label="↑${UP_LABEL} ↓${DOWN_LABEL}"