#!/usr/bin/env sh

source "$HOME/.config/sketchybar/colors.sh"

# Get time with custom format
TIME=$(date '+%a %b %d  %I:%M %p')

sketchybar --set $NAME label="$TIME" \
                      label.color=$FG0