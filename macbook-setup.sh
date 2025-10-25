#!/bin/bash

# MacBook Pro-like Setup Script for Ubuntu 24.04
# This script automates keyboard remapping and various MacBook-friendly tweaks
# Based on: https://gist.github.com/bernhardfritz/f250ceaec666a974341b422debb6ae1a

set -e  # Exit on error

echo "==================================="
echo "MacBook Pro Setup for Ubuntu 24.04"
echo "==================================="
echo ""

# Check if running as root
if [ "$EUID" -eq 0 ]; then 
   echo "Please do not run this script as root"
   exit 1
fi

# Update package lists
echo "[1/6] Updating package lists..."
sudo apt update

# Install gnome-tweaks
echo "[2/6] Installing gnome-tweaks..."
sudo apt install -y gnome-tweaks

# Install keyd
echo "[3/6] Installing keyd..."
sudo add-apt-repository -y ppa:keyd-team/ppa
sudo apt update
sudo apt install -y keyd

# Create keyd configuration directory if it doesn't exist
echo "[4/6] Setting up keyd configuration..."
sudo mkdir -p /etc/keyd

# Create the default.conf file
echo "[5/6] Creating keyd configuration file..."
sudo tee /etc/keyd/default.conf > /dev/null << 'EOF'
[ids]

*

[main]

# Maps capslock to escape when pressed and control when held.
capslock = overload(control, esc)

# Remaps the escape key to capslock
esc = capslock

# Swap meta (command) with control
leftmeta = leftcontrol
leftcontrol = leftmeta

# Swap right alt (option) with right control
rightalt = rightcontrol
rightcontrol = rightalt
EOF

# Enable and start keyd
echo "[6/6] Enabling and starting keyd service..."
sudo systemctl enable keyd
sudo systemctl start keyd
sudo keyd reload

echo ""
echo "==================================="
echo "Setup Complete!"
echo "==================================="
echo ""
echo "What was configured:"
echo "  ✓ Swapped Command (⌘) and Control keys"
echo "  ✓ Swapped right Alt (⌥) and right Control"
echo "  ✓ Caps Lock → Escape when tapped, Control when held"
echo "  ✓ Escape → Caps Lock"
echo ""
echo "Additional manual steps recommended:"
echo ""
echo "1. Fix Activities Overview shortcut:"
echo "   - Open 'Tweaks' → Keyboard → Overview Shortcut"
echo "   - Set to 'Right Super'"
echo ""
echo "2. Configure function keys (F3, F4 for overview/apps):"
echo "   - Open 'Settings' → Keyboard → View and Customize Shortcuts"
echo "   - System → Assign F3 to 'Show the overview'"
echo "   - System → Assign F4 to 'Show all apps'"
echo ""
echo "3. Configure screenshots (Cmd+Shift+3/4):"
echo "   - Settings → Keyboard → Screenshots"
echo "   - Assign shortcuts as desired"
echo ""
echo "4. Configure media keys (F7-F9):"
echo "   - Settings → Keyboard → Sound and Media"
echo "   - Assign F7, F8, F9 to media controls"
echo ""
echo "5. Disable touchpad acceleration:"
echo "   - Open 'Tweaks' → Mouse & Touchpad"
echo "   - Disable 'Touchpad Acceleration'"
echo ""
echo "6. Terminal copy/paste (Cmd+C/V):"
echo "   - Terminal → Preferences → Shortcuts"
echo "   - Set Copy to Cmd+C, Paste to Cmd+V"
echo ""
echo "You may need to log out and log back in for all changes to take effect."
echo ""
echo "To undo these changes, run:"
echo "  sudo rm /etc/keyd/default.conf"
echo "  sudo systemctl stop keyd"
echo "  sudo systemctl disable keyd"
echo ""
