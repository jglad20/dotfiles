#!/bin/bash
# Grafana status for tmux status bar

# Check for Grafana environment or local instance
if [ -n "$GRAFANA_URL" ]; then
    # Check if Grafana is reachable
    if curl -s "$GRAFANA_URL/api/health" >/dev/null 2>&1; then
        echo "📈GRF:🟢"
    else
        echo "📈GRF:🔴"
    fi
elif pgrep -x "grafana-server" >/dev/null 2>&1; then
    # Check if local Grafana is running
    echo "📈GRF:●"
else
    echo ""
fi