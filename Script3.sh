#!/bin/bash
# Script 3: Disk and Permission Auditor
# Author: Hardik | Course: Open Source Software

# --- Directories to check ---
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp")

# --- Your chosen software config directory ---
SOFTWARE_NAME="apache2"
CONFIG_DIR="/etc/apache2"

echo "=========================================="
echo "        Directory Audit Report"
echo "=========================================="

for DIR in "${DIRS[@]}"; do
    if [ -d "$DIR" ]; then
        # Get permissions, owner, group
        PERMS=$(ls -ld "$DIR" | awk '{print $1, $3, $4}')
        
        # Get size of directory
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)
        
        echo "$DIR => Permissions: $PERMS | Size: $SIZE"
    else
        echo "$DIR does not exist on this system"
    fi
done

# --- Config directory check ---
echo "------------------------------------------"
echo " Software Config Directory Check"
echo "------------------------------------------"

if [ -d "$CONFIG_DIR" ]; then
    CONFIG_INFO=$(ls -ld "$CONFIG_DIR" | awk '{print $1, $3, $4}')
    echo "$SOFTWARE_NAME config found at $CONFIG_DIR"
    echo "Permissions: $CONFIG_INFO"
else
    echo "$SOFTWARE_NAME config directory NOT found at $CONFIG_DIR"
fi

echo "=========================================="