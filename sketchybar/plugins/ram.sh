#!/usr/bin/env sh

source "$CONFIG_DIR/colors.sh"

# Get memory pressure and usage
MEMORY_PRESSURE=$(memory_pressure | grep "System-wide memory free percentage" | awk '{print 100-$5}' | cut -d'%' -f1)
RAM_USAGE=$(printf "%.0f" $MEMORY_PRESSURE)

# Get actual memory values
TOTAL_MEM=$(sysctl -n hw.memsize | awk '{printf "%.1f", $1/1024/1024/1024}')
USED_MEM=$(echo "$TOTAL_MEM * $RAM_USAGE / 100" | bc -l | awk '{printf "%.1f", $1}')

# Dynamic color based on usage
if [ $RAM_USAGE -gt 80 ]; then
  COLOR=$RED
  ICON=󰍛
elif [ $RAM_USAGE -gt 60 ]; then
  COLOR=$YELLOW
  ICON=
else
  COLOR=$GREEN
  ICON=
fi

sketchybar --set memory \
  icon=$ICON \
  icon.color=$COLOR \
  label="${USED_MEM}/${TOTAL_MEM}GB"