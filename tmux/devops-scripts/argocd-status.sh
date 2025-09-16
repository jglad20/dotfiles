#!/bin/bash
# ArgoCD status for tmux status bar

# Check if argocd CLI is installed
if command -v argocd >/dev/null 2>&1; then
    # Check if logged in
    if argocd account get-user-info >/dev/null 2>&1; then
        # Get current context
        CONTEXT=$(argocd context 2>/dev/null | grep '*' | awk '{print $2}')
        
        # Count synced/out-of-sync apps
        APP_STATUS=$(argocd app list -o json 2>/dev/null | jq -r '.[].status.sync.status' 2>/dev/null | sort | uniq -c)
        SYNCED=$(echo "$APP_STATUS" | grep "Synced" | awk '{print $1}' || echo "0")
        OUT_OF_SYNC=$(echo "$APP_STATUS" | grep "OutOfSync" | awk '{print $1}' || echo "0")
        
        if [ -n "$SYNCED" ] || [ -n "$OUT_OF_SYNC" ]; then
            echo "🔄CD:${SYNCED}✓/${OUT_OF_SYNC}⚠"
        else
            echo "🔄CD:${CONTEXT:0:10}"
        fi
    else
        echo ""
    fi
else
    echo ""
fi