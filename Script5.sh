#!/bin/bash
# Script 5: Open Source Manifesto Generator
# Author: Hardik | Course: Open Source Software

echo "=========================================="
echo " Open Source Manifesto Generator"
echo "=========================================="
echo "Answer three questions to generate your manifesto."
echo ""

# --- User Input ---
read -p "1. Name one open-source tool you use every day: " TOOL
read -p "2. In one word, what does 'freedom' mean to you? " FREEDOM
read -p "3. Name one thing you would build and share freely: " BUILD

# --- Date and Output File ---
DATE=$(date '+%d %B %Y')
USER_NAME=$(whoami)
OUTPUT="manifesto_${USER_NAME}.txt"

# --- Generate Manifesto ---
echo "------------------------------------------" > "$OUTPUT"
echo " Open Source Manifesto" >> "$OUTPUT"
echo "------------------------------------------" >> "$OUTPUT"
echo "Author : $USER_NAME" >> "$OUTPUT"
echo "Date   : $DATE" >> "$OUTPUT"
echo "" >> "$OUTPUT"

echo "I believe in the power of open-source software. Tools like $TOOL are not just utilities, but symbols of collaboration and shared innovation. To me, freedom means '$FREEDOM' — the ability to learn, modify, and distribute knowledge without barriers." >> "$OUTPUT"

echo "" >> "$OUTPUT"

echo "In the future, I aspire to build and openly share $BUILD, contributing back to the community that empowers millions. Open source is not just code; it is a philosophy of trust, transparency, and collective growth." >> "$OUTPUT"

echo "" >> "$OUTPUT"
echo "------------------------------------------" >> "$OUTPUT"

# --- Display Output ---
echo ""
echo "Manifesto saved to $OUTPUT"
echo ""
cat "$OUTPUT"