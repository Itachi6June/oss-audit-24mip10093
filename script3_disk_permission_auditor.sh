#!/bin/bash
# ============================================================
# Script 3: Disk and Permission Auditor
# Author: [Your Name] | Roll: [Your Roll Number]
# Course: Open Source Software | Chosen Software: VLC Media Player
# Description: Loops through key system directories, reports
#              disk usage and permissions. Also checks VLC's
#              config directory specifically.
# ============================================================

# --- Array of important system directories to audit ---
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp" "/usr/share/doc/vlc")

echo "============================================================"
echo "            DISK AND PERMISSION AUDIT REPORT               "
echo "============================================================"
echo ""
printf "%-30s %-20s %-10s\n" "Directory" "Permissions (type owner group)" "Size"
echo "------------------------------------------------------------"

# --- For loop: iterate over each directory in the array ---
for DIR in "${DIRS[@]}"; do
    if [ -d "$DIR" ]; then
        # ls -ld gives permissions, owner, group of the directory itself
        # awk extracts columns: $1=perms, $3=owner, $4=group
        PERMS=$(ls -ld "$DIR" | awk '{print $1, $3, $4}')

        # du -sh gives human-readable total size; 2>/dev/null suppresses permission errors
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)

        # printf for aligned, readable output
        printf "%-30s %-20s %-10s\n" "$DIR" "$PERMS" "$SIZE"
    else
        # Directory does not exist on this system
        printf "%-30s %s\n" "$DIR" "[NOT FOUND on this system]"
    fi
done

echo ""
echo "============================================================"
echo "         VLC MEDIA PLAYER — CONFIG DIRECTORY CHECK         "
echo "============================================================"

# --- Check VLC's user-level config directory ---
# VLC stores its config in ~/.config/vlc for the current user
VLC_CONFIG_DIR="$HOME/.config/vlc"

if [ -d "$VLC_CONFIG_DIR" ]; then
    echo ""
    echo "  VLC config directory found: $VLC_CONFIG_DIR"

    # Show permissions of the config directory
    VLC_PERMS=$(ls -ld "$VLC_CONFIG_DIR" | awk '{print $1, $3, $4}')
    VLC_SIZE=$(du -sh "$VLC_CONFIG_DIR" 2>/dev/null | cut -f1)

    echo "  Permissions : $VLC_PERMS"
    echo "  Size        : $VLC_SIZE"
    echo ""
    echo "  Contents of VLC config directory:"

    # List files inside VLC config directory
    ls -lh "$VLC_CONFIG_DIR" 2>/dev/null
else
    echo ""
    echo "  VLC config directory ($VLC_CONFIG_DIR) does not exist yet."
    echo "  It is created the first time VLC is launched by this user."
fi

# --- Check VLC system-wide binary location ---
VLC_BIN=$(which vlc 2>/dev/null)
if [ -n "$VLC_BIN" ]; then
    echo ""
    echo "  VLC binary location : $VLC_BIN"
    BIN_PERMS=$(ls -lh "$VLC_BIN" | awk '{print $1, $3, $4, $5}')
    echo "  Binary permissions  : $BIN_PERMS"
else
    echo ""
    echo "  VLC binary not found in PATH. Is VLC installed?"
    echo "  Install with: sudo apt install vlc"
fi

echo "============================================================"
