#!/bin/bash
# Script 1: System Identity Report
# Author: Hardik | Course: Open Source Software

# --- Variables ---
STUDENT_NAME="Hardik"
SOFTWARE_CHOICE="Linux System"

# --- System info ---
KERNEL=$(uname -r)
USER_NAME=$(whoami)
HOME_DIR=$HOME
UPTIME=$(uptime -p)
CURRENT_DATE=$(date)

# Get Linux Distribution Name
DISTRO=$(cat /etc/os-release | grep PRETTY_NAME | cut -d= -f2 | tr -d '"')

# --- Display ---
echo "=========================================="
echo "   Open Source Audit — $STUDENT_NAME"
echo "=========================================="
echo "Software      : $SOFTWARE_CHOICE"
echo "Distribution  : $DISTRO"
echo "Kernel        : $KERNEL"
echo "------------------------------------------"
echo "User          : $USER_NAME"
echo "Home Directory: $HOME_DIR"
echo "------------------------------------------"
echo "Uptime        : $UPTIME"
echo "Date & Time   : $CURRENT_DATE"
echo "------------------------------------------"
echo "License Info  : This Linux system is primarily"
echo "                covered under the GNU General"
echo "                Public License (GPL)."
echo "=========================================="
echo " Welcome to your Linux System!"
echo "=========================================="