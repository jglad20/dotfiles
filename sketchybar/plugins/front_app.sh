#!/usr/bin/env sh

source "$HOME/.config/sketchybar/colors.sh"

# Get current app
APP_NAME=$(osascript -e 'tell application "System Events" to get name of first application process whose frontmost is true')

# Map app names to icons
case "$APP_NAME" in
  "Code"|"Visual Studio Code") ICON=" " ;;
  "WezTerm"|"Terminal"|"iTerm2"|"Alacritty"|"kitty") ICON=" " ;;
  "Safari") ICON=" " ;;
  "Arc") ICON="󰞍 " ;;
  "Google Chrome"|"Chrome") ICON=" " ;;
  "Firefox") ICON=" " ;;
  "Brave Browser") ICON="󰇩 " ;;
  "Finder") ICON=" " ;;
  "Slack") ICON="󰒱 " ;;
  "Discord") ICON="󰙯 " ;;
  "Spotify") ICON=" " ;;
  "Apple Music"|"Music") ICON=" " ;;
  "Mail") ICON=" " ;;
  "Messages") ICON=" " ;;
  "FaceTime") ICON=" " ;;
  "Calendar") ICON=" " ;;
  "Notes") ICON=" " ;;
  "Obsidian") ICON=" " ;;
  "Telegram") ICON=" " ;;
  "WhatsApp") ICON=" " ;;
  "Signal") ICON="󰈎 " ;;
  "Zoom"|"zoom.us") ICON="󰨜 " ;;
  "Microsoft Teams") ICON="󰊻 " ;;
  "Notion") ICON=" " ;;
  "Linear") ICON=" " ;;
  "Figma") ICON=" " ;;
  "Sketch") ICON=" " ;;
  "Photoshop"|"Adobe Photoshop") ICON=" " ;;
  "Illustrator"|"Adobe Illustrator") ICON=" " ;;
  "IntelliJ IDEA") ICON=" " ;;
  "PyCharm") ICON=" " ;;
  "WebStorm") ICON=" " ;;
  "Android Studio") ICON=" " ;;
  "Xcode") ICON=" " ;;
  "Docker"|"Docker Desktop") ICON=" " ;;
  "Postman") ICON=" " ;;
  "TablePlus") ICON=" " ;;
  "DBeaver") ICON=" " ;;
  "Preview") ICON=" " ;;
  "System Preferences"|"System Settings") ICON=" " ;;
  "Activity Monitor") ICON="󰘚 " ;;
  "App Store") ICON=" " ;;
  "Books") ICON=" " ;;
  "Podcasts") ICON=" " ;;
  "TV") ICON=" " ;;
  "Photos") ICON=" " ;;
  "GoodNotes"|"GoodNotes 5") ICON=" " ;;
  "Bear") ICON="󰠅 " ;;
  "Things"|"Things 3") ICON=" " ;;
  "Todoist") ICON=" " ;;
  "1Password"|"1Password 7") ICON=" " ;;
  "Bitwarden") ICON=" " ;;
  "CleanMyMac"|"CleanMyMac X") ICON=" " ;;
  "Bartender"|"Bartender 4") ICON=" " ;;
  "Alfred") ICON=" " ;;
  "Raycast") ICON=" " ;;
  "Rectangle") ICON=" " ;;
  "Magnet") ICON=" " ;;
  "Amphetamine") ICON="󰅐 " ;;
  "The Unarchiver") ICON=" " ;;
  "Keka") ICON=" " ;;
  "VLC") ICON="󰕼 " ;;
  "IINA") ICON=" " ;;
  "Plex") ICON=" " ;;
  "Steam") ICON=" " ;;
  "Battle.net") ICON=" " ;;
  "Epic Games Launcher") ICON=" " ;;
  "OmniGraffle") ICON=" " ;;
  "Keynote") ICON=" " ;;
  "Pages") ICON=" " ;;
  "Numbers") ICON=" " ;;
  "Microsoft Word") ICON=" " ;;
  "Microsoft Excel") ICON=" " ;;
  "Microsoft PowerPoint") ICON=" " ;;
  "Microsoft Outlook") ICON=" " ;;
  "stable") ICON=" " ;;
  "Stable Diffusion") ICON=" " ;;
  "ComfyUI") ICON="󰺵 " ;;
  "Blender") ICON=" " ;;
  "DaVinci Resolve") ICON=" " ;;
  "Final Cut Pro") ICON=" " ;;
  "Logic Pro"|"Logic Pro X") ICON=" " ;;
  "Ableton Live") ICON=" " ;;
  "OBS"|"OBS Studio") ICON=" " ;;
  "HandBrake") ICON=" " ;;
  "Transmission") ICON=" " ;;
  "qBittorrent") ICON=" " ;;
  "Cyberduck") ICON=" " ;;
  "Transmit") ICON=" " ;;
  "FileZilla") ICON=" " ;;
  "Nova") ICON=" " ;;
  "Sublime Text") ICON=" " ;;
  "TextEdit") ICON=" " ;;
  "BBEdit") ICON=" " ;;
  "Vim"|"MacVim") ICON=" " ;;
  "Emacs") ICON=" " ;;
  "GitHub Desktop") ICON=" " ;;
  "SourceTree") ICON=" " ;;
  "Tower") ICON=" " ;;
  "Fork") ICON=" " ;;
  "GitKraken") ICON=" " ;;
  *) ICON=" " ;;  # Default icon for unknown apps
esac

# Update sketchybar with icon and app name
sketchybar --set $NAME label="${ICON}${APP_NAME}" \
                      label.color=$BRIGHT_AQUA