#!/usr/bin/env sh

sketchybar --add item battery right \
  --set battery \
    update_freq=30 \
    icon.color=$BRIGHT_GREEN \
    label.color=$FG1 \
    background.color=$BACKGROUND_1 \
    background.corner_radius=5 \
    background.height=26 \
    background.padding_right=5 \
    background.padding_left=5 \
    script="$PLUGIN_DIR/battery.sh" \
  --subscribe battery system_woke power_source_change