#!/usr/bin/env sh

CONFIG_DIR="$HOME/.config/sketchybar"
source "$CONFIG_DIR/colors.sh"

STATE=$(osascript -e 'tell application "System Events"
  set appList to {}
  if application process "Spotify" exists then
    set appList to appList & "Spotify"
  end if
  if application process "Music" exists then
    set appList to appList & "Music"
  end if
  return appList
end tell' 2>/dev/null)

if [[ "$STATE" == *"Spotify"* ]]; then
  TRACK=$(osascript -e 'tell application "Spotify" to get name of current track' 2>/dev/null)
  ARTIST=$(osascript -e 'tell application "Spotify" to get artist of current track' 2>/dev/null)
  PLAYING=$(osascript -e 'tell application "Spotify" to get player state as string' 2>/dev/null)
  APP_ICON=
elif [[ "$STATE" == *"Music"* ]]; then
  TRACK=$(osascript -e 'tell application "Music" to get name of current track' 2>/dev/null)
  ARTIST=$(osascript -e 'tell application "Music" to get artist of current track' 2>/dev/null)
  PLAYING=$(osascript -e 'tell application "Music" to get player state as string' 2>/dev/null)
  APP_ICON=
else
  TRACK=""
  ARTIST=""
  PLAYING="stopped"
  APP_ICON=󰝚
fi

if [ "$PLAYING" = "playing" ]; then
  ICON=󰏤
  COLOR=$GREEN
elif [ "$PLAYING" = "paused" ]; then
  ICON=󰐊
  COLOR=$YELLOW
else
  ICON=󰓛
  COLOR=$GREY
fi

if [ -n "$TRACK" ]; then
  # Truncate if too long
  if [ ${#TRACK} -gt 20 ]; then
    TRACK="${TRACK:0:20}..."
  fi
  if [ ${#ARTIST} -gt 20 ]; then
    ARTIST="${ARTIST:0:20}..."
  fi
  LABEL="$TRACK - $ARTIST"
else
  LABEL="Not Playing"
fi

sketchybar --set media \
  icon="$APP_ICON" \
  icon.color=$COLOR \
  label="$LABEL"