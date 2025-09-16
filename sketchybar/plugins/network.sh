#!/usr/bin/env sh

source "$HOME/.config/sketchybar/colors.sh"

# Get network info
WIFI_STATUS=$(ifconfig en0 | grep status | awk '{print $2}')
SSID=$(networksetup -getairportnetwork en0 | awk -F': ' '{print $2}')

if [[ $WIFI_STATUS == "active" ]] && [[ $SSID != "" ]]; then
  ICON=$WIFI_CONNECTED
  LABEL="$SSID"
  COLOR=$BRIGHT_BLUE
else
  ICON=$WIFI_DISCONNECTED
  LABEL="Offline"
  COLOR=$GREY
fi

sketchybar --set network \
  icon="$ICON" \
  label="$LABEL" \
  icon.color=$COLOR