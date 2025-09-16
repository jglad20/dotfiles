#!/usr/bin/env sh

CONFIG_DIR="$HOME/.config/sketchybar"
source "$CONFIG_DIR/colors.sh"

# Get Bitcoin price
BTC_PRICE=$(curl -s "https://api.coinbase.com/v2/exchange-rates?currency=BTC" | grep -o '"USD":"[^"]*' | cut -d'"' -f4 | cut -d'.' -f1)

if [ -n "$BTC_PRICE" ]; then
  # Format with K for thousands
  if [ ${#BTC_PRICE} -gt 3 ]; then
    BTC_K=$((BTC_PRICE / 1000))
    LABEL="₿ ${BTC_K}K"
  else
    LABEL="₿ $BTC_PRICE"
  fi
  
  # Color based on 24h change (simplified)
  COLOR=$GREEN
else
  LABEL="₿ ---"
  COLOR=$GREY
fi

sketchybar --set crypto \
  icon=󰠓 \
  icon.color=$ORANGE \
  label="$LABEL" \
  label.color=$COLOR