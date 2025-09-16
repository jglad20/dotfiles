#!/bin/bash
# Helm status for tmux status bar

# Check if helm is installed
if command -v helm >/dev/null 2>&1; then
    # Get current namespace from kubectl context
    NAMESPACE=$(kubectl config view --minify -o jsonpath='{.contexts[0].context.namespace}' 2>/dev/null || echo "default")
    
    # Count helm releases in current namespace
    RELEASES=$(helm list -n "$NAMESPACE" 2>/dev/null | grep -c deployed || echo "0")
    
    # Check for failed releases
    FAILED=$(helm list -n "$NAMESPACE" --failed 2>/dev/null | grep -c failed || echo "0")
    
    if [ "$FAILED" -gt 0 ]; then
        echo "⎈HLM:${RELEASES}✓/${FAILED}❌"
    elif [ "$RELEASES" -gt 0 ]; then
        echo "⎈HLM:${RELEASES}"
    else
        echo ""
    fi
else
    echo ""
fi