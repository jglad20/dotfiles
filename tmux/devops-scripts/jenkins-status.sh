#!/bin/bash
# Jenkins status for tmux status bar

# Check for Jenkins CLI or environment variables
if [ -n "$JENKINS_URL" ] || [ -f "$HOME/.jenkins-cli" ]; then
    # Try to get Jenkins URL from env or config
    JENKINS_URL="${JENKINS_URL:-$(grep 'url=' ~/.jenkins-cli 2>/dev/null | cut -d'=' -f2)}"
    
    if [ -n "$JENKINS_URL" ]; then
        # Try to get queue info if jenkins-cli is available
        if command -v jenkins-cli >/dev/null 2>&1; then
            QUEUE=$(jenkins-cli queue 2>/dev/null | wc -l | tr -d ' ')
            echo "🔨JNK:Q${QUEUE}"
        else
            echo "🔨JNK:●"
        fi
    fi
else
    echo ""
fi