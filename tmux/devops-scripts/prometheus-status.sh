#!/bin/bash
# Prometheus status for tmux status bar

# Check if promtool is installed (Prometheus CLI)
if command -v promtool >/dev/null 2>&1; then
    # Check for prometheus config
    if [ -f "prometheus.yml" ] || [ -f "/etc/prometheus/prometheus.yml" ]; then
        echo "📊PROM:✓"
    else
        echo "📊PROM"
    fi
elif [ -n "$PROMETHEUS_URL" ]; then
    # Check if Prometheus is reachable via env var
    if curl -s "$PROMETHEUS_URL/-/healthy" >/dev/null 2>&1; then
        echo "📊PROM:🟢"
    else
        echo "📊PROM:🔴"
    fi
else
    echo ""
fi