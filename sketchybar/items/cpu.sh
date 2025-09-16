#!/usr/bin/env sh

sketchybar --add item cpu right \
  --set cpu \
    update_freq=2 \
    icon=$CPU \
    icon.color=$BLUE \
    label.color=$WHITE \
    background.color=$BACKGROUND_1 \
    background.corner_radius=5 \
    background.height=26 \
    background.padding_right=5 \
    background.padding_left=5 \
    script="$PLUGIN_DIR/cpu.sh"