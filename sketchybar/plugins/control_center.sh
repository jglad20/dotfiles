#!/usr/bin/env sh

# Quick toggles menu
osascript -e 'tell application "System Events" to tell process "ControlCenter"
  click menu bar item "Control Center" of menu bar 1
end tell'