#!/bin/bash
# GitLab CI/CD status for tmux status bar

# Check if we're in a git repo with GitLab CI
if [ -f ".gitlab-ci.yml" ]; then
    # Check if glab CLI is available
    if command -v glab >/dev/null 2>&1; then
        # Get latest pipeline status
        PIPELINE_STATUS=$(glab ci status 2>/dev/null | head -n1 | awk '{print $2}')
        
        case "$PIPELINE_STATUS" in
            "success"|"passed")
                STATUS="✅"
                ;;
            "failed")
                STATUS="❌"
                ;;
            "running")
                STATUS="🔄"
                ;;
            "pending")
                STATUS="⏳"
                ;;
            *)
                STATUS="?"
                ;;
        esac
        
        echo "🦊GL:${STATUS}"
    else
        echo "🦊GL:○"
    fi
else
    echo ""
fi