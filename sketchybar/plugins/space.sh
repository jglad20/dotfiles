#!/usr/bin/env sh

source "$CONFIG_DIR/colors.sh"

# The $SELECTED variable is available for space components and indicates if
# the space invoking this script (with name: $NAME) is currently selected:
# https://felixkratz.github.io/SketchyBar/config/components#space----associate-mission-control-spaces-with-an-item

SPACE_SIDS=(1 2 3 4 5 6 7 8 9)

for sid in "${SPACE_SIDS[@]}"
do
  if [ "$SELECTED" = "true" ] && [ "$sid" = "$SID" ]; then
    sketchybar --animate tanh 20 \
               --set space.$sid \
                 background.drawing=on \
                 background.color=$ACCENT_COLOR \
                 background.border_color=$ACCENT_COLOR \
                 icon.color=$BG0_H \
                 label.color=$BG0_H
  else
    sketchybar --animate tanh 20 \
               --set space.$sid \
                 background.drawing=off \
                 icon.color=$GREY \
                 label.color=$GREY
  fi
done

# Get windows in space
if [ "$SELECTED" = "true" ]; then
  WINDOWS=$(aerospace list-windows --workspace $SID 2>/dev/null)
  
  if [ -n "$WINDOWS" ]; then
    APP_NAMES=$(echo "$WINDOWS" | awk -F'|' '{print $2}' | sort -u | head -3)
    LABEL=""
    
    while IFS= read -r app; do
      app=$(echo "$app" | xargs)  # Trim whitespace
      case "$app" in
        "Code") ICON="" ;;
        "WezTerm"|"Terminal") ICON="" ;;
        "Safari"|"Arc"|"Chrome") ICON="" ;;
        "Finder") ICON="" ;;
        "Slack") ICON="󰒱" ;;
        "Discord") ICON="󰙯" ;;
        "Spotify") ICON="" ;;
        *) ICON="" ;;
      esac
      LABEL="${LABEL} ${ICON}"
    done <<< "$APP_NAMES"
    
    sketchybar --set space.$SID label="$LABEL" label.drawing=on
  else
    sketchybar --set space.$SID label.drawing=off
  fi
else
  sketchybar --set space.$SID label.drawing=off
fi