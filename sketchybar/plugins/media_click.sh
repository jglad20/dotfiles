#!/usr/bin/env sh

# Toggle play/pause for any media
osascript -e 'tell application "System Events" to key code 49 using {command down}' 2>/dev/null || \
osascript -e 'tell application "Spotify" to playpause' 2>/dev/null || \
osascript -e 'tell application "Music" to playpause' 2>/dev/null