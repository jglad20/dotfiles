#!/usr/bin/env sh

source "$HOME/.config/sketchybar/colors.sh"

if [ "$SENDER" = "aerospace_workspace_change" ]; then
  # Update all workspace items with animation
  for i in {1..9}; do
    if [ "$FOCUSED_WORKSPACE" = "$i" ]; then
      sketchybar --animate sin 10 \
                 --set space.$i icon.color=$BRIGHT_ORANGE \
                               background.color=$BRIGHT_ORANGE \
                               icon.color=$BG0_H \
                               background.border_color=$BRIGHT_ORANGE \
                               background.border_width=2
    else
      # Check if workspace has windows
      WINDOWS=$(aerospace list-windows --workspace $i 2>/dev/null | wc -l)
      if [ $WINDOWS -gt 0 ]; then
        sketchybar --animate sin 10 \
                   --set space.$i icon.color=$BRIGHT_AQUA \
                                 background.color=$BG2 \
                                 background.border_color=$BRIGHT_AQUA \
                                 background.border_width=1
      else
        sketchybar --animate sin 10 \
                   --set space.$i icon.color=$GREY \
                                 background.color=$BG1 \
                                 background.border_color=$TRANSPARENT \
                                 background.border_width=0
      fi
    fi
  done
elif [ "$SENDER" = "mouse.entered" ]; then
  sketchybar --animate sin 10 \
             --set $NAME background.color=$BG3 \
                        background.border_color=$BRIGHT_ORANGE \
                        background.border_width=1
elif [ "$SENDER" = "mouse.exited" ]; then
  # Reset to current state
  WORKSPACE_NUM="${NAME#space.}"
  if [ "$AEROSPACE_FOCUSED_WORKSPACE" = "$WORKSPACE_NUM" ]; then
    sketchybar --animate sin 10 \
               --set $NAME background.color=$BRIGHT_ORANGE
  else
    WINDOWS=$(aerospace list-windows --workspace $WORKSPACE_NUM 2>/dev/null | wc -l)
    if [ $WINDOWS -gt 0 ]; then
      sketchybar --animate sin 10 \
                 --set $NAME background.color=$BG2
    else
      sketchybar --animate sin 10 \
                 --set $NAME background.color=$BG1
    fi
  fi
fi