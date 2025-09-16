#!/usr/bin/env sh

osascript -e "set volume output volume ((output volume of (get volume settings)) + 5)"
sketchybar --trigger volume_change