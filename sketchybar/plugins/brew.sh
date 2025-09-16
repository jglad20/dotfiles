#!/usr/bin/env sh

CONFIG_DIR="$HOME/.config/sketchybar"
source "$CONFIG_DIR/colors.sh"

# Check for outdated brew packages (cached for performance)
CACHE_FILE="/tmp/brew_outdated_cache"
CACHE_AGE=3600  # 1 hour

if [ ! -f "$CACHE_FILE" ] || [ $(( $(date +%s) - $(stat -f %m "$CACHE_FILE" 2>/dev/null || echo 0) )) -gt $CACHE_AGE ]; then
  brew outdated --quiet | wc -l | xargs > "$CACHE_FILE" 2>/dev/null &
fi

COUNT=$(cat "$CACHE_FILE" 2>/dev/null || echo "0")

if [ "$COUNT" -gt 0 ]; then
  ICON=󰏔
  LABEL="$COUNT"
  COLOR=$YELLOW
  sketchybar --set brew \
    icon="$ICON" \
    icon.color=$COLOR \
    label="$LABEL" \
    label.drawing=on
else
  sketchybar --set brew \
    icon=󰏔 \
    icon.color=$GREEN \
    label.drawing=off
fi