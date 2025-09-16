#!/usr/bin/env sh

CONFIG_DIR="$HOME/.config/sketchybar"
source "$CONFIG_DIR/colors.sh"

# Get location based on IP
LOCATION=$(curl -s "http://ipinfo.io/city" 2>/dev/null)

if [ -z "$LOCATION" ]; then
  LOCATION="San Francisco"
fi

# Get weather using wttr.in
WEATHER=$(curl -s "wttr.in/${LOCATION}?format=%c+%t" 2>/dev/null)

if [ -z "$WEATHER" ]; then
  ICON=󰖐
  LABEL="N/A"
  COLOR=$GREY
else
  # Parse weather condition for icon
  if [[ "$WEATHER" == *"☀"* ]] || [[ "$WEATHER" == *"🌞"* ]]; then
    ICON=󰖙
    COLOR=$YELLOW
  elif [[ "$WEATHER" == *"☁"* ]] || [[ "$WEATHER" == *"⛅"* ]]; then
    ICON=󰖐
    COLOR=$GREY
  elif [[ "$WEATHER" == *"🌧"* ]] || [[ "$WEATHER" == *"🌦"* ]]; then
    ICON=󰖖
    COLOR=$BLUE
  elif [[ "$WEATHER" == *"⛈"* ]]; then
    ICON=󰖓
    COLOR=$MAGENTA
  elif [[ "$WEATHER" == *"❄"* ]] || [[ "$WEATHER" == *"🌨"* ]]; then
    ICON=󰖘
    COLOR=$WHITE
  else
    ICON=󰖙
    COLOR=$GREEN
  fi
  
  # Extract temperature
  TEMP=$(echo "$WEATHER" | sed 's/.*\([-+][0-9]*°[CF]\).*/\1/')
  LABEL="$LOCATION $TEMP"
fi

sketchybar --set weather \
  icon="$ICON" \
  icon.color=$COLOR \
  label="$LABEL"