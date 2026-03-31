#!/bin/bash
# Script 2: FOSS Package Inspector
# Author: Hardik | Course: Open Source Software

PACKAGE="git"   # You can pass package name as argument

# Check if package name is provided
if [ -z "$PACKAGE" ]; then
    echo "Usage: ./script2.sh <package-name>"
    exit 1
fi

# --- Check if package is installed (Debian/Ubuntu/WSL) ---
if dpkg -l | grep -w "$PACKAGE" &>/dev/null; then
    echo "=========================================="
    echo " $PACKAGE is installed."
    echo "=========================================="
    
    # Display package details
    dpkg -s "$PACKAGE" | grep -E 'Version|Maintainer|Description'
else
    echo "=========================================="
    echo " $PACKAGE is NOT installed."
    echo "=========================================="
fi

# --- Case Statement (Philosophy Notes) ---
echo "------------------------------------------"
echo " Package Insight:"
echo "------------------------------------------"

case $PACKAGE in
    apache2)
        echo "Apache: the web server that built the open internet"
        ;;
    mysql-server)
        echo "MySQL: open source at the heart of millions of apps"
        ;;
    vlc)
        echo "VLC: freedom to play any media, anywhere"
        ;;
    firefox)
        echo "Firefox: privacy-focused browsing powered by open web values"
        ;;
    git)
        echo "Git: distributed version control enabling collaborative coding"
        ;;
    python3)
        echo "Python: simplicity and power for developers and researchers"
        ;;
    *)
        echo "This package is part of the open-source ecosystem."
        ;;
esac

echo "=========================================="