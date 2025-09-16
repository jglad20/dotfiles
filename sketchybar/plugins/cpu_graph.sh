#!/usr/bin/env sh

source "$CONFIG_DIR/colors.sh"

# Get CPU usage
CPU_USAGE=$(top -l 2 -n 0 -F | egrep -o ' [0-9]+\.[0-9]+% idle' | tail -1 | awk '{print 100-$1}' | cut -d'%' -f1)
CPU_PERCENT=$(printf "%.0f" $CPU_USAGE)

# Update graph
sketchybar --push cpu.sys $CPU_USAGE

# Update percentage label with dynamic color
if [ $CPU_PERCENT -gt 80 ]; then
  COLOR=$RED
elif [ $CPU_PERCENT -gt 50 ]; then
  COLOR=$YELLOW
else
  COLOR=$GREEN
fi

sketchybar --set cpu.percent label="${CPU_PERCENT}%" label.color=$COLOR