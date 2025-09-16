#!/usr/bin/env sh

# Kill any existing sketchybar instances
killall sketchybar 2>/dev/null

CONFIG_DIR="$HOME/.config/sketchybar"
source "$CONFIG_DIR/colors.sh"
source "$CONFIG_DIR/icons.sh"

PLUGIN_DIR="$CONFIG_DIR/plugins"
FONT="3270 Nerd Font Mono"

# ────────────────────────────────────────────────────────────
# TOP BAR - WORKSPACES, APP, TIME
# ────────────────────────────────────────────────────────────

# Launch first instance for top bar
sketchybar --bar \
  height=34 \
  color=$BAR_COLOR \
  position=top \
  sticky=on \
  padding_right=8 \
  padding_left=8 \
  y_offset=0 \
  blur_radius=20 \
  topmost=window &

# Wait for initialization
sleep 0.2

# Configure defaults
sketchybar --default \
  icon.font="$FONT:Bold:22.0" \
  label.font="$FONT:Regular:15.0" \
  icon.color=$FG0 \
  label.color=$FG1 \
  background.height=30 \
  background.corner_radius=6

# Add workspace numbers 1-9 (VERY LARGE AND BOLD)
for i in {1..9}; do
  sketchybar --add space space.$i left \
    --set space.$i \
      space=$i \
      icon=$i \
      icon.font="$FONT:Bold:24.0" \
      icon.color=$BRIGHT_ORANGE \
      icon.padding_left=14 \
      icon.padding_right=14 \
      label.drawing=off \
      background.color=$BLACK \
      background.corner_radius=8 \
      background.height=28 \
      script="$PLUGIN_DIR/space_windows.sh" \
      click_script="aerospace workspace $i" \
    --subscribe space.$i aerospace_workspace_change
done

# Separator
sketchybar --add item sep1 left \
  --set sep1 \
    icon="╱" \
    icon.color=$ACCENT_COLOR \
    icon.font="$FONT:Regular:28.0" \
    label.drawing=off \
    padding_left=8 \
    padding_right=8

# Current App
sketchybar --add item front_app left \
  --set front_app \
    icon.drawing=off \
    label.font="$FONT:Bold:18.0" \
    label.color=$BRIGHT_AQUA \
    script="$PLUGIN_DIR/front_app.sh" \
  --subscribe front_app front_app_switched

# Clock center
sketchybar --add item clock center \
  --set clock \
    icon.drawing=off \
    label.font="$FONT:Bold:18.0" \
    label.color=$FG0 \
    script="$PLUGIN_DIR/clock.sh" \
    update_freq=10

# Date right
sketchybar --add item calendar right \
  --set calendar \
    icon.drawing=off \
    label.font="$FONT:Bold:16.0" \
    background.color=$BG2 \
    background.padding_left=12 \
    background.padding_right=12 \
    script="$PLUGIN_DIR/calendar.sh" \
    update_freq=30

# Update top bar
sketchybar --update

echo "✓ Top bar launched with workspaces 1-9"

# ────────────────────────────────────────────────────────────
# BOTTOM BAR - SYSTEM CONTROLS
# ────────────────────────────────────────────────────────────

# Launch second instance for bottom bar
sketchybar-bottom --bar \
  height=34 \
  color=$BAR_COLOR \
  position=bottom \
  sticky=on \
  padding_right=8 \
  padding_left=8 \
  y_offset=0 \
  blur_radius=20 \
  topmost=window &

# Wait for initialization
sleep 0.2

# Configure bottom bar defaults
sketchybar-bottom --default \
  icon.font="$FONT:Regular:22.0" \
  label.font="$FONT:Regular:15.0" \
  icon.color=$FG1 \
  label.color=$FG1 \
  background.height=30

# LEFT - Media
sketchybar-bottom --add item media left \
  --set media \
    icon=󰝚 \
    label.max_chars=35 \
    scroll_texts=on \
    script="$PLUGIN_DIR/media.sh" \
    update_freq=1

sketchybar-bottom --add item weather left \
  --set weather \
    icon=󰖙 \
    script="$PLUGIN_DIR/weather.sh" \
    update_freq=1800

# CENTER - Clipboard/Shazam
sketchybar-bottom --add item clipboard center \
  --set clipboard \
    icon=󰅇 \
    label.max_chars=30 \
    script="$PLUGIN_DIR/clipboard.sh" \
    update_freq=1

sketchybar-bottom --add item shazam center \
  --set shazam \
    icon=♫ \
    script="$PLUGIN_DIR/shazam.sh" \
    update_freq=5

# RIGHT - System Controls
sketchybar-bottom --add item network_speed right \
  --set network_speed \
    icon=󰓅 \
    script="$PLUGIN_DIR/network_speed.sh" \
    update_freq=2

sketchybar-bottom --add item cpu right \
  --set cpu \
    icon=󰻠 \
    script="$PLUGIN_DIR/cpu.sh" \
    update_freq=3

sketchybar-bottom --add item memory right \
  --set memory \
    icon=󰍛 \
    script="$PLUGIN_DIR/ram.sh" \
    update_freq=10

sketchybar-bottom --add item battery right \
  --set battery \
    script="$PLUGIN_DIR/battery.sh" \
    update_freq=60

# Volume controls
sketchybar-bottom --add item volume_down right \
  --set volume_down \
    icon=󰝞 \
    icon.font="$FONT:Regular:24.0" \
    label.drawing=off \
    click_script="osascript -e 'set volume output volume ((output volume of (get volume settings)) - 5)'"

sketchybar-bottom --add item volume right \
  --set volume \
    script="$PLUGIN_DIR/volume_enhanced.sh" \
    click_script="$PLUGIN_DIR/volume_toggle.sh"

sketchybar-bottom --add item volume_up right \
  --set volume_up \
    icon=󰝝 \
    icon.font="$FONT:Regular:24.0" \
    label.drawing=off \
    click_script="osascript -e 'set volume output volume ((output volume of (get volume settings)) + 5)'"

sketchybar-bottom --add item wifi right \
  --set wifi \
    icon=󰤨 \
    script="$PLUGIN_DIR/wifi.sh" \
    update_freq=5

# Update bottom bar
sketchybar-bottom --update

echo "✓ Bottom bar launched with system controls"
echo "✓ Two-line Sketchybar setup complete!"