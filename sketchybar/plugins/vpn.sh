#!/usr/bin/env sh

CONFIG_DIR="$HOME/.config/sketchybar"
source "$CONFIG_DIR/colors.sh"

# Check for VPN connections (works with most VPN types)
VPN_STATUS=$(scutil --nc list | grep Connected | wc -l)

if [ "$VPN_STATUS" -gt 0 ]; then
  ICON=󰦝
  COLOR=$GREEN
  LABEL="VPN"
  sketchybar --set vpn \
    icon="$ICON" \
    icon.color=$COLOR \
    label="$LABEL" \
    label.drawing=on
else
  sketchybar --set vpn \
    icon=󰦞 \
    icon.color=$GREY \
    label.drawing=off
fi