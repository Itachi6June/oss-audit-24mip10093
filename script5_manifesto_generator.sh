#!/bin/bash
# ============================================================
# Script 5: Open Source Manifesto Generator
# Author: [Your Name] | Roll: [Your Roll Number]
# Course: Open Source Software | Chosen Software: VLC Media Player
# Description: Interactively asks the user three questions and
#              composes a personalised open source philosophy
#              statement, saved to a .txt file.
# ============================================================

# --- Alias demonstration (as a comment, showing the concept) ---
# In a live shell session you could define: alias today='date +%d\ %B\ %Y'
# Here we use the date command directly for the same effect.

echo "============================================================"
echo "         OPEN SOURCE MANIFESTO GENERATOR                   "
echo "============================================================"
echo ""
echo "  Answer three questions to generate your personal"
echo "  open source philosophy manifesto."
echo ""

# --- Interactively read answers from the user using 'read' ---

# Question 1: A tool they use every day
read -p "  1. Name one open-source tool you use every day: " TOOL

# Question 2: What freedom means to them in one word
read -p "  2. In one word, what does 'freedom' mean to you? " FREEDOM

# Question 3: Something they would build and share
read -p "  3. Name one thing you would build and share freely: " BUILD

echo ""
echo "  Generating your manifesto..."
echo ""

# --- Date and output filename ---
DATE=$(date '+%d %B %Y')                  # Formatted date for the manifesto
OUTPUT="manifesto_$(whoami).txt"          # Output filename includes username

# --- String concatenation to compose the manifesto paragraph ---
# Each echo >> appends a line to the output file

# Clear/create the output file first (> overwrites)
echo "============================================================" > "$OUTPUT"
echo "  MY OPEN SOURCE MANIFESTO" >> "$OUTPUT"
echo "  Generated on: $DATE" >> "$OUTPUT"
echo "  By: $(whoami)" >> "$OUTPUT"
echo "============================================================" >> "$OUTPUT"
echo "" >> "$OUTPUT"

# --- Compose the personalised paragraph using the user's answers ---
echo "  Every day, I rely on $TOOL — a tool built not by" >> "$OUTPUT"
echo "  a corporation seeking profit, but by developers who" >> "$OUTPUT"
echo "  believed that knowledge should be shared. To me, that" >> "$OUTPUT"
echo "  is what $FREEDOM means: not just the absence of cost," >> "$OUTPUT"
echo "  but the presence of trust between creators and users." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "  Open source taught me that the most powerful things" >> "$OUTPUT"
echo "  are built in the open — where anyone can read, fix," >> "$OUTPUT"
echo "  improve, and question. This is why, when I build" >> "$OUTPUT"
echo "  $BUILD, I will share it freely." >> "$OUTPUT"
echo "  Not because I have to, but because I understand now" >> "$OUTPUT"
echo "  what it means to stand on the shoulders of those who" >> "$OUTPUT"
echo "  shared before me." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "  Software is not just code. It is a choice about the" >> "$OUTPUT"
echo "  kind of world we want to live in. I choose open." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "============================================================" >> "$OUTPUT"

# --- Confirm save and display the manifesto ---
echo "  Manifesto saved to: $OUTPUT"
echo ""
echo "------------------------------------------------------------"

# Display the saved file content
cat "$OUTPUT"

echo "------------------------------------------------------------"
echo ""
echo "  Share it. Fork it. Improve it. That is the open way."
echo "============================================================"
