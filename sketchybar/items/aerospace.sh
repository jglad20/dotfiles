#!/usr/bin/env sh

# Aerospace workspace indicator
sketchybar --add event aerospace_workspace_change

# Create workspace items for workspaces 1-9
for i in {1..9}; do
  sketchybar --add item space.$i left \
    --set space.$i \
      icon=$i \
      icon.font="SF Pro:Bold:14.0" \
      icon.padding_left=8 \
      icon.padding_right=8 \
      label.drawing=off \
      background.color=$BACKGROUND_1 \
      background.corner_radius=5 \
      background.height=26 \
      icon.color=$WORKSPACE_INACTIVE \
      click_script="aerospace workspace $i" \
    --subscribe space.$i aerospace_workspace_change
done

# Workspace change handler
sketchybar --add item aerospace_helper left \
  --set aerospace_helper \
    drawing=off \
    script="$PLUGIN_DIR/aerospace.sh" \
  --subscribe aerospace_helper aerospace_workspace_change