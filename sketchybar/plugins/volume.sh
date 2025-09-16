#!/usr/bin/env sh

source "$HOME/.config/sketchybar/colors.sh"

# Get volume level
VOLUME=$(osascript -e "output volume of (get volume settings)")

# Volume icon based on level
if [ "$VOLUME" -eq 0 ]; then
  ICON="󰝟"
  COLOR=$GREY
elif [ "$VOLUME" -lt 30 ]; then
  ICON="󰕿"
  COLOR=$BRIGHT_YELLOW
elif [ "$VOLUME" -lt 60 ]; then
  ICON="󰖀"
  COLOR=$BRIGHT_YELLOW
else
  ICON="󰕾"
  COLOR=$BRIGHT_GREEN
fi

# Handle events
if [ "$SENDER" = "mouse.clicked" ]; then
  osascript -e "set volume output muted not (output muted of (get volume settings))"
elif [ "$SENDER" = "mouse.entered" ]; then
  sketchybar --animate sin 10 \
             --set $NAME background.color=$BG3 \
                        background.border_color=$BRIGHT_YELLOW \
                        background.border_width=1
elif [ "$SENDER" = "mouse.exited" ]; then
  sketchybar --animate sin 10 \
             --set $NAME background.color=$BG1 \
                        background.border_color=$TRANSPARENT \
                        background.border_width=0
fi

sketchybar --set $NAME icon="$ICON" \
                      icon.color=$COLOR \
                      label="${VOLUME}%"