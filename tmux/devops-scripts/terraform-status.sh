#!/bin/bash
# Terraform status for tmux status bar

# Check if we're in a terraform directory
if [ -f "terraform.tfstate" ] || [ -f ".terraform/terraform.tfstate" ] || [ -d ".terraform" ]; then
    # Get current workspace
    WORKSPACE=$(terraform workspace show 2>/dev/null || echo "default")
    
    # Check if there are pending changes
    if terraform plan -detailed-exitcode >/dev/null 2>&1; then
        STATUS="✓"
    else
        STATUS="⚠"
    fi
    
    echo "🔧TF:${WORKSPACE}${STATUS}"
else
    echo ""
fi