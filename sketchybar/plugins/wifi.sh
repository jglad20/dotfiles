#!/usr/bin/env sh

CONFIG_DIR="$HOME/.config/sketchybar"
source "$CONFIG_DIR/colors.sh"

# Get current WiFi network name
WIFI_SSID=$(system_profiler SPAirPortDataType | awk -F': ' '/Current Network Information:/{getline; gsub(/^[ \t]+|:$/, ""); print}' | head -1)

# If empty, try alternative methods
if [ -z "$WIFI_SSID" ]; then
  WIFI_SSID=$(/System/Library/PrivateFrameworks/Apple80211.framework/Versions/Current/Resources/airport -I | grep " SSID" | awk '{print $2}')
fi

if [ -z "$WIFI_SSID" ]; then
  WIFI_SSID=$(networksetup -getairportnetwork en0 2>/dev/null | sed 's/Current Wi-Fi Network: //')
fi

# Handle special characters in SSID
if [ -z "$WIFI_SSID" ] || [ "$WIFI_SSID" = "You are not associated with an AirPort network." ]; then
  ICON=󰤭
  LABEL="No WiFi"
  COLOR=$RED
else
  ICON=󰤨
  # Escape special characters for display
  LABEL="${WIFI_SSID//\'/\'}"
  COLOR=$GREEN
fi

sketchybar --set wifi \
  icon="$ICON" \
  icon.color=$COLOR \
  label="$LABEL"