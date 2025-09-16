#!/usr/bin/env sh

source "$HOME/.config/sketchybar/colors.sh"

# Get GitHub notifications (requires gh CLI and authentication)
COUNT=$(gh api notifications 2>/dev/null | jq 'length' 2>/dev/null || echo "0")

if [ "$COUNT" -gt 0 ]; then
  sketchybar --set $NAME icon= \
                        icon.color=$BRIGHT_ORANGE \
                        label="$COUNT" \
                        label.drawing=on \
                        background.color=$BG2 \
                        background.border_color=$BRIGHT_ORANGE \
                        background.border_width=1
else
  sketchybar --set $NAME icon= \
                        icon.color=$GREY \
                        label.drawing=off \
                        background.color=$BG1 \
                        background.border_color=$TRANSPARENT \
                        background.border_width=0
fi

# Handle hover
if [ "$SENDER" = "mouse.entered" ]; then
  sketchybar --animate sin 10 \
             --set $NAME background.color=$BG3 \
                        icon.color=$BRIGHT_ORANGE
elif [ "$SENDER" = "mouse.exited" ]; then
  if [ "$COUNT" -gt 0 ]; then
    sketchybar --animate sin 10 \
               --set $NAME background.color=$BG2
  else
    sketchybar --animate sin 10 \
               --set $NAME background.color=$BG1 \
                          icon.color=$GREY
  fi
fi