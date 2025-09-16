#!/bin/bash
# Ansible status for tmux status bar

# Check if ansible is installed
if command -v ansible >/dev/null 2>&1; then
    # Get ansible version
    VERSION=$(ansible --version 2>/dev/null | head -n1 | awk '{print $2}')
    
    # Check for ansible.cfg in current directory
    if [ -f "ansible.cfg" ]; then
        CONFIG="✓"
    else
        CONFIG=""
    fi
    
    # Check for inventory
    if [ -f "inventory" ] || [ -f "hosts" ] || [ -d "inventory" ]; then
        INV="📋"
    else
        INV=""
    fi
    
    if [ -n "$CONFIG" ] || [ -n "$INV" ]; then
        echo "📚ANS:${VERSION:0:3}${CONFIG}${INV}"
    fi
else
    echo ""
fi