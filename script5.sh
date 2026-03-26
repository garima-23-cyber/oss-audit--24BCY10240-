#!/bin/bash
# Script 5: Open Source Manifesto Generator
# Author: Garima
# Course: Open Source Software
# Unit: 5 (Advanced Shell Scripting)

echo "--- Answer three questions to generate your manifesto ---"
echo

# Asking the user interactive questions [cite: 193, 194, 195]
read -p "1. Name one open-source tool you use every day: " TOOL
read -p "2. In one word, what does 'freedom' mean to you? " FREEDOM
read -p "3. Name one thing you would build and share freely: " BUILD

# Formatting the date and output filename [cite: 197, 198]
DATE=$(date +'%d %B %Y')
OUTPUT="manifesto_$(whoami).txt"

# Composing the paragraph and writing to file [cite: 199, 200]
echo "Personal Open Source Manifesto" > $OUTPUT
echo "Created on: $DATE" >> $OUTPUT
echo "------------------------------------------" >> $OUTPUT
echo "As a developer, I rely on $TOOL to power my workflow." >> $OUTPUT
echo "To me, open source represents true $FREEDOM." >> $OUTPUT
echo "In the future, I commit to building $BUILD and sharing it" >> $OUTPUT
echo "with the global community to keep innovation alive." >> $OUTPUT

echo
echo "Success! Manifesto saved to $OUTPUT" [cite: 201]
echo "--- Your Generated Manifesto ---"
cat $OUTPUT [cite: 202]

# Demonstration of an alias concept as required [cite: 188]
# alias show_manifesto='cat manifesto_$(whoami).txt'
