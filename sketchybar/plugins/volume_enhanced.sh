#!/usr/bin/env sh

CONFIG_DIR="$HOME/.config/sketchybar"
source "$CONFIG_DIR/colors.sh"

VOLUME=$(osascript -e "output volume of (get volume settings)")
MUTED=$(osascript -e "output muted of (get volume settings)")

if [ "$MUTED" = "true" ]; then
  ICON=󰖁
  COLOR=$RED
  LABEL="Muted"
else
  case ${VOLUME} in
    [0-9]) ICON=󰕿; COLOR=$YELLOW ;;
    [1-3][0-9]) ICON=󰖀; COLOR=$YELLOW ;;
    [4-6][0-9]) ICON=󰕾; COLOR=$GREEN ;;
    *) ICON=󰕾; COLOR=$GREEN ;;
  esac
  LABEL="${VOLUME}%"
fi

# Create volume bar visualization
BAR=""
FILLED=$((VOLUME / 10))
for i in $(seq 1 10); do
  if [ $i -le $FILLED ]; then
    BAR="${BAR}█"
  else
    BAR="${BAR}░"
  fi
done

sketchybar --set volume_enhanced \
  icon="$ICON" \
  icon.color=$COLOR \
  label="$LABEL $BAR"