#!/bin/bash
# ============================================================
# Script 2: FOSS Package Inspector
# Author: [Your Name] | Roll: [Your Roll Number]
# Course: Open Source Software | Chosen Software: VLC Media Player
# Description: Checks if a FOSS package is installed, displays
#              its version and license, and uses a case statement
#              to print a philosophy note about the package.
# ============================================================

# --- Package to inspect (our chosen software is VLC) ---
PACKAGE="vlc"   # Change to any package name to inspect others

# --- Check if the package is installed using dpkg (Ubuntu/Debian) ---
# dpkg -l lists installed packages; grep -q checks silently
if dpkg -l "$PACKAGE" 2>/dev/null | grep -q "^ii"; then
    # Package IS installed — display details
    echo "------------------------------------------------------------"
    echo "  Package '$PACKAGE' is INSTALLED on this system."
    echo "------------------------------------------------------------"

    # Extract version, description, and license info from dpkg
    VERSION=$(dpkg -l "$PACKAGE" | grep "^ii" | awk '{print $3}')
    echo "  Version     : $VERSION"

    # apt-cache show gives more detailed metadata including the license/section
    echo ""
    echo "  Package Details (from apt-cache):"
    apt-cache show "$PACKAGE" 2>/dev/null | grep -E "^(Version|Section|Maintainer|Homepage|Description)" | head -10

else
    # Package is NOT installed — inform the user and suggest install command
    echo "------------------------------------------------------------"
    echo "  Package '$PACKAGE' is NOT installed on this system."
    echo "  To install it, run: sudo apt install $PACKAGE"
    echo "------------------------------------------------------------"
fi

# --- Case statement: philosophy note based on package name ---
# This maps known FOSS packages to a one-line philosophy message
echo ""
echo "  Open Source Philosophy Note:"
echo "  ----------------------------"
case $PACKAGE in
    vlc)
        echo "  VLC: Born in a university dorm, built by students,"
        echo "  shared with the world — proof that open source"
        echo "  transcends commercial boundaries."
        ;;
    firefox)
        echo "  Firefox: A nonprofit's stand for an open, free web"
        echo "  against the tide of proprietary browser dominance."
        ;;
    git)
        echo "  Git: Linus Torvalds built it in two weeks when"
        echo "  proprietary tools failed him — now it powers all software."
        ;;
    python3 | python)
        echo "  Python: Shaped entirely by its community, a language"
        echo "  that proves open governance creates lasting tools."
        ;;
    apache2 | httpd)
        echo "  Apache: The open web server that proved FOSS could"
        echo "  power the commercial internet better than any vendor."
        ;;
    mysql | mariadb)
        echo "  MySQL/MariaDB: A dual-license model that sparked the"
        echo "  debate — can open source and commerce truly coexist?"
        ;;
    libreoffice)
        echo "  LibreOffice: A community fork that proved users can"
        echo "  rescue their own tools when a company loses the plot."
        ;;
    *)
        # Default case for any other package
        echo "  '$PACKAGE': Every open-source tool stands on the"
        echo "  shoulders of those who chose to share rather than sell."
        ;;
esac

echo "------------------------------------------------------------"
