#!/usr/bin/env sh

sketchybar --add item network right \
  --set network \
    update_freq=5 \
    icon=$WIFI_CONNECTED \
    icon.color=$BRIGHT_BLUE \
    label.color=$FG1 \
    background.color=$BACKGROUND_1 \
    background.corner_radius=5 \
    background.height=26 \
    background.padding_right=5 \
    background.padding_left=5 \
    script="$PLUGIN_DIR/network.sh"