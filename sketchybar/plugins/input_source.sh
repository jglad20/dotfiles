#!/usr/bin/env sh

CONFIG_DIR="$HOME/.config/sketchybar"
source "$CONFIG_DIR/colors.sh"

# Get current input source
SOURCE=$(defaults read ~/Library/Preferences/com.apple.HIToolbox.plist AppleSelectedInputSources | egrep -w 'KeyboardLayout Name' | sed -E 's/^.+ = \"?([^\"]+)\"?;$/\1/')

case "$SOURCE" in
  *"U.S."*)
    LABEL="US"
    ICON=󰌌
    COLOR=$BLUE
    ;;
  *"ABC"*)
    LABEL="ABC"
    ICON=󰌌
    COLOR=$GREEN
    ;;
  *"Russian"*)
    LABEL="RU"
    ICON=󰌌
    COLOR=$RED
    ;;
  *"Spanish"*)
    LABEL="ES"
    ICON=󰌌
    COLOR=$YELLOW
    ;;
  *)
    LABEL="${SOURCE:0:3}"
    ICON=󰌌
    COLOR=$WHITE
    ;;
esac

sketchybar --set input_source \
  icon="$ICON" \
  icon.color=$COLOR \
  label="$LABEL"