#!/bin/bash
# ============================================================
# Script 1: System Identity Report
# Author: [Your Name] | Roll: [Your Roll Number]
# Course: Open Source Software | Chosen Software: VLC Media Player
# Description: Displays a welcome screen with system information
#              including kernel, user, uptime, distro, and license.
# ============================================================

# --- Student Variables ---
STUDENT_NAME="[Your Name]"         # Replace with your name
ROLL_NUMBER="[Your Roll Number]"   # Replace with your roll number
SOFTWARE_CHOICE="VLC Media Player" # Chosen open-source software

# --- Gather System Information using command substitution $() ---
KERNEL=$(uname -r)                        # Current kernel version
USER_NAME=$(whoami)                       # Currently logged-in user
HOME_DIR=$HOME                            # Home directory of current user
UPTIME=$(uptime -p)                       # Human-readable uptime string
CURRENT_DATE=$(date '+%A, %d %B %Y')      # Formatted date e.g. Monday, 01 April 2026
CURRENT_TIME=$(date '+%H:%M:%S')          # 24-hour current time

# --- Detect Linux Distribution Name ---
# lsb_release is available on Ubuntu/Debian; fallback reads /etc/os-release
DISTRO=$(lsb_release -ds 2>/dev/null || grep PRETTY_NAME /etc/os-release | cut -d= -f2 | tr -d '"')

# --- OS License Note ---
# Ubuntu is built on Linux (GPL v2) and ships various FOSS-licensed packages
OS_LICENSE="GPL v2 (Linux Kernel) + Various FOSS Licenses (Ubuntu packages)"

# --- Display the System Identity Report ---
echo "============================================================"
echo "        OPEN SOURCE AUDIT — SYSTEM IDENTITY REPORT         "
echo "============================================================"
echo ""
echo "  Student     : $STUDENT_NAME  ($ROLL_NUMBER)"
echo "  Software    : $SOFTWARE_CHOICE"
echo "------------------------------------------------------------"
echo "  Distribution: $DISTRO"
echo "  Kernel      : $KERNEL"
echo "  Logged In As: $USER_NAME"
echo "  Home Dir    : $HOME_DIR"
echo "  Uptime      : $UPTIME"
echo "  Date        : $CURRENT_DATE"
echo "  Time        : $CURRENT_TIME"
echo "------------------------------------------------------------"
echo "  OS License  : $OS_LICENSE"
echo ""
echo "  This system runs entirely on open-source software."
echo "  The Linux kernel (GPL v2) requires all modifications"
echo "  to be shared back — the same spirit behind VLC Media"
echo "  Player, which is free for everyone to use and modify."
echo "============================================================"
