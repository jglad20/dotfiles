#!/bin/bash
# Docker Compose status for tmux status bar

# Check if docker-compose is installed
if command -v docker-compose >/dev/null 2>&1 || command -v docker >/dev/null 2>&1; then
    # Check if we're in a docker-compose project
    if [ -f "docker-compose.yml" ] || [ -f "docker-compose.yaml" ] || [ -f "compose.yml" ] || [ -f "compose.yaml" ]; then
        # Try docker compose (v2) first, then docker-compose (v1)
        if command -v docker >/dev/null 2>&1 && docker compose version >/dev/null 2>&1; then
            COMPOSE_CMD="docker compose"
        else
            COMPOSE_CMD="docker-compose"
        fi
        
        # Count running containers for this compose project
        RUNNING=$($COMPOSE_CMD ps -q 2>/dev/null | wc -l | tr -d ' ')
        
        if [ "$RUNNING" -gt 0 ]; then
            echo "🐙DC:${RUNNING}"
        else
            echo "🐙DC:○"
        fi
    fi
else
    echo ""
fi