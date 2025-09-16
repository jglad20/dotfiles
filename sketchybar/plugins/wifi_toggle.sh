#!/usr/bin/env sh

# Toggle WiFi on/off
WIFI_STATUS=$(networksetup -getairportpower en0 | awk '{print $4}')

if [ "$WIFI_STATUS" = "On" ]; then
  networksetup -setairportpower en0 off
else
  networksetup -setairportpower en0 on
fi