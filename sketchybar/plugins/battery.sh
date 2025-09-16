#!/usr/bin/env sh

source "$HOME/.config/sketchybar/colors.sh"

BATTERY_INFO="$(pmset -g batt)"
PERCENTAGE=$(echo "$BATTERY_INFO" | grep -Eo "\d+%" | cut -d% -f1)
CHARGING=$(echo "$BATTERY_INFO" | grep 'AC Power')

if [ "$PERCENTAGE" = "" ]; then
  exit 0
fi

# Select icon based on battery level
if [[ $CHARGING != "" ]]; then
  ICON=$BATTERY_CHARGING
  COLOR=$BRIGHT_YELLOW
elif [ $PERCENTAGE -gt 80 ]; then
  ICON=$BATTERY_100
  COLOR=$BRIGHT_GREEN
elif [ $PERCENTAGE -gt 60 ]; then
  ICON=$BATTERY_75
  COLOR=$BRIGHT_AQUA
elif [ $PERCENTAGE -gt 40 ]; then
  ICON=$BATTERY_50
  COLOR=$BRIGHT_YELLOW
elif [ $PERCENTAGE -gt 20 ]; then
  ICON=$BATTERY_25
  COLOR=$BRIGHT_ORANGE
else
  ICON=$BATTERY_0
  COLOR=$BRIGHT_RED
fi

sketchybar --set battery \
  icon="$ICON" \
  label="${PERCENTAGE}%" \
  icon.color=$COLOR