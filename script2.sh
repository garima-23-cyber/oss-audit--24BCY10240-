#!/bin/bash
# Script 2: FOSS Package Inspector
# Author: Garima

PACKAGE="git"

# Check if git is installed using dpkg (Kali/Debian method)
if dpkg -l | grep -q "^ii  $PACKAGE "; then
    echo "$PACKAGE is installed."
    # Use grep to show Version and License info [cite: 139]
    dpkg -s $PACKAGE | grep -E 'Version|Section'
    
    # Case statement for philosophy note [cite: 141]
    case $PACKAGE in
        git)
            echo "Philosophy: The tool Linus built when proprietary failed him." 
            ;;
        *)
            echo "An essential open-source tool."
            ;;
    esac
else
    echo "$PACKAGE is NOT installed."
fi
