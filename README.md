# Johnny's Dotfiles 🚀

My personal macOS configuration files featuring Gruvbox theme and 3270 Nerd Font Mono.

## Features

- **Sketchybar**: Custom status bar with workspace indicators, system monitors, and media controls
- **AeroSpace**: Tiling window manager with floating windows support
- **Tmux**: Terminal multiplexer configuration
- **Starship**: Cross-shell prompt
- **Kitty**: GPU-accelerated terminal emulator

## Prerequisites

```bash
# Install Homebrew
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# Install required tools
brew install sketchybar aerospace tmux starship kitty
brew tap FelixKratz/formulae
brew install borders

# Install 3270 Nerd Font
brew tap homebrew/cask-fonts
brew install --cask font-3270-nerd-font
```

## Installation

```bash
# Clone this repository
git clone https://github.com/jglad20/dotfiles.git ~/Workspaces/dotfiles

# Sketchybar
ln -sf ~/Workspaces/dotfiles/sketchybar ~/.config/sketchybar
brew services start sketchybar

# AeroSpace
ln -sf ~/Workspaces/dotfiles/aerospace ~/.config/aerospace
aerospace reload-config

# Tmux
ln -sf ~/Workspaces/dotfiles/tmux/tmux.conf ~/.tmux.conf
tmux source-file ~/.tmux.conf

# Starship
ln -sf ~/Workspaces/dotfiles/starship/starship.toml ~/.config/starship.toml

# Kitty
ln -sf ~/Workspaces/dotfiles/kitty ~/.config/kitty
```

## Key Bindings

### AeroSpace Window Management
- `Option + 1-9`: Switch to workspace 1-9
- `Option + Shift + 1-9`: Move window to workspace 1-9
- `Option + F`: Toggle floating/tiled mode
- `Option + H/J/K/L`: Focus left/down/up/right window
- `Option + Shift + H/J/K/L`: Move window left/down/up/right

### Sketchybar
- Click workspace numbers to switch
- Click volume to toggle mute
- Click WiFi to toggle on/off
- Media controls for Spotify/Apple Music

## Configuration

All configurations use:
- **Theme**: Gruvbox High-Contrast Dark
- **Font**: 3270 Nerd Font Mono
- **Colors**: Orange accent (#fe8019), Aqua highlights (#8ec07c)

## Customization

Edit configuration files in their respective directories:
- `sketchybar/sketchybarrc`: Main bar configuration
- `aerospace/aerospace.toml`: Window management settings
- `tmux/tmux.conf`: Terminal multiplexer settings
- `starship/starship.toml`: Shell prompt configuration
- `kitty/kitty.conf`: Terminal emulator settings

## License

MIT