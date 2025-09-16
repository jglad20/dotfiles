#!/bin/bash
# Vagrant status for tmux status bar

# Check if vagrant is installed
if command -v vagrant >/dev/null 2>&1; then
    # Check if we're in a vagrant project directory
    if [ -f "Vagrantfile" ]; then
        # Get VM status
        VM_STATUS=$(vagrant status --machine-readable 2>/dev/null | grep ',state,' | cut -d',' -f4 | head -n1)
        
        case "$VM_STATUS" in
            "running")
                STATUS="🟢"
                ;;
            "suspended"|"saved")
                STATUS="🟡"
                ;;
            "poweroff"|"stopped")
                STATUS="🔴"
                ;;
            "not_created")
                STATUS="⚪"
                ;;
            *)
                STATUS="?"
                ;;
        esac
        
        echo "📦VAG:${STATUS}"
    else
        # Show global status if vagrant global-status has VMs
        GLOBAL_VMS=$(vagrant global-status --prune 2>/dev/null | grep -c "running\|saved" || echo "0")
        if [ "$GLOBAL_VMS" -gt 0 ]; then
            echo "📦VAG:${GLOBAL_VMS}"
        fi
    fi
else
    echo ""
fi