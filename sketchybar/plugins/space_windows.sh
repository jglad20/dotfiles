#!/usr/bin/env sh

source "$CONFIG_DIR/colors.sh"

# Update all space icons based on aerospace state
SPACE_SIDS=(1 2 3 4 5 6 7 8 9)

for sid in "${SPACE_SIDS[@]}"
do
  # Check if this is the focused workspace
  if [ "$FOCUSED_WORKSPACE" = "$sid" ]; then
    sketchybar --animate tanh 20 \
               --set space.$sid \
                 background.drawing=on \
                 background.color=$ACCENT_COLOR \
                 background.border_color=$ACCENT_COLOR \
                 icon.color=$BG0_H
  else
    # Check if workspace has windows
    WINDOWS=$(aerospace list-windows --workspace $sid 2>/dev/null | wc -l)
    if [ $WINDOWS -gt 0 ]; then
      sketchybar --animate tanh 20 \
                 --set space.$sid \
                   background.drawing=on \
                   background.color=$BG2 \
                   background.border_color=$GREY \
                   icon.color=$FG1
    else
      sketchybar --animate tanh 20 \
                 --set space.$sid \
                   background.drawing=off \
                   icon.color=$GREY
    fi
  fi
done