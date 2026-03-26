#!/bin/bash
# Script 1: System Identity Report
# Author: Garima
# Course: Open Source Software
# Date: March 2026 [cite: 103, 104]

# --- Variables --- [cite: 105]
STUDENT_NAME="Garima"
SOFTWARE_CHOICE="Git"

# --- Gathering System info --- [cite: 109]
KERNEL=$(uname -r) [cite: 110]
USER_NAME=$(whoami) [cite: 110]
UPTIME=$(uptime -p) [cite: 111]
DISTRO=$(lsb_release -ds)
CURRENT_DATE=$(date)
HOME_DIR=$HOME

# --- Display --- [cite: 113]
echo "=========================================="
echo "          $SOFTWARE_CHOICE Open Source Audit" [cite: 117]
echo "=========================================="
echo "Student Name : $STUDENT_NAME" [cite: 118]
echo "------------------------------------------"
echo "Operating System : $DISTRO" [cite: 124]
echo "Kernel Version   : $KERNEL" [cite: 120]
echo "Current User     : $USER_NAME" [cite: 121]
echo "Home Directory   : $HOME_DIR"
echo "System Uptime    : $UPTIME" [cite: 123]
echo "Current Date/Time: $CURRENT_DATE" [cite: 124]
echo "------------------------------------------"
echo "Message: This Operating System is covered by the GNU GPL License." [cite: 98, 124]
echo "=========================================="
