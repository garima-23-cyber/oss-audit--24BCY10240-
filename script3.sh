#!/bin/bash
# Script 3: Disk and Permission Auditor
# Author: Garima
# Course: Open Source Software

# List of important system directories to audit
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp")

echo "Directory Audit Report"
echo "------------------------------------------"

# Loop through each directory in the list [cite: 154]
for DIR in "${DIRS[@]}"; do
    if [ -d "$DIR" ]; then
        # Extract permissions, owner, and group [cite: 157]
        PERMS=$(ls -ld "$DIR" | awk '{print $1, $3, $4}')
        # Get directory size [cite: 157]
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)
        echo "$DIR => Permissions: $PERMS | Size: $SIZE"
    else
        echo "$DIR does not exist on this system" [cite: 161]
    fi
done

# Audit your specific software's config directory [cite: 162]
echo "------------------------------------------"
GIT_CONFIG="$HOME/.gitconfig"
if [ -f "$GIT_CONFIG" ]; then
    echo "Git Config Found: $GIT_CONFIG"
    ls -l "$GIT_CONFIG" | awk '{print "Permissions: " $1 " | Owner: " $3}'
else
    echo "Git global config not found yet."
fi
