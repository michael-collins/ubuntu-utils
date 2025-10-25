#!/bin/bash

# MacBook Pro-like Setup Script for Ubuntu 24.04
# Based on: https://gist.github.com/bernhardfritz/f250ceaec666a974341b422debb6ae1a
# This script ONLY swaps Command/Control keys as described in the gist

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
echo "[1/5] Updating package lists..."
sudo apt update

# Install gnome-tweaks
echo "[2/5] Installing gnome-tweaks..."
sudo apt install -y gnome-tweaks

# Install keyd
echo "[3/5] Installing keyd..."
sudo add-apt-repository -y ppa:keyd-team/ppa
sudo apt update
sudo apt install -y keyd

# Create keyd configuration directory if it doesn't exist
echo "[4/5] Setting up keyd configuration..."
sudo mkdir -p /etc/keyd

# Create the default.conf file - ONLY swapping Command and Control
echo "[5/5] Creating keyd configuration file..."
sudo tee /etc/keyd/default.conf > /dev/null << 'EOF'
[ids]

*

[main]

# Swap Command (Meta/Super) with Control
leftmeta = leftcontrol
leftcontrol = leftmeta
EOF

# Enable and start keyd
echo "Enabling and starting keyd service..."
sudo systemctl enable keyd
sudo systemctl restart keyd

# Wait a moment for the service to start
sleep 2

# Configure Command+Tab for app switching
echo ""
echo "Configuring Command+Tab for app switching..."
gsettings set org.gnome.desktop.wm.keybindings switch-applications "['<Super>Tab']"
gsettings set org.gnome.desktop.wm.keybindings switch-applications-backward "['<Shift><Super>Tab']"

# Configure Command+` for switching windows of same app
echo "Configuring Command+\` for same-app window switching..."
gsettings set org.gnome.desktop.wm.keybindings switch-group "['<Super>grave']"
gsettings set org.gnome.desktop.wm.keybindings switch-group-backward "['<Shift><Super>grave']"

echo ""
echo "==================================="
echo "Setup Complete!"
echo "==================================="
echo ""
echo "What was configured:"
echo "  ✓ Swapped Command (⌘) and Control keys"
echo "  ✓ Cmd+C/Cmd+V now work like on macOS!"
echo "  ✓ Cmd+Tab for app switching"
echo "  ✓ Cmd+\` for switching windows of same app"
echo ""
echo "IMPORTANT - Complete these manual steps:"
echo ""
echo "1. Fix Activities Overview (REQUIRED):"
echo "   The left Control key now opens Activities Overview because"
echo "   it's been swapped with Command. To fix this:"
echo "   - Open 'Tweaks' app"
echo "   - Go to Keyboard → Overview Shortcut"
echo "   - Set to 'Right Super' (this prevents accidental activation)"
echo ""
echo "2. Configure F3 and F4 keys (Mission Control & Launchpad):"
echo "   - Open Settings → Keyboard → View and Customize Shortcuts → System"
echo "   - Assign F3 to 'Show the overview'"
echo "   - Assign F4 to 'Show all apps'"
echo ""
echo "3. Configure screenshot shortcuts (Cmd+Shift+3/4):"
echo "   - Settings → Keyboard → Screenshots"
echo "   - 'Take a screenshot' → Cmd+Shift+3"
echo "   - 'Take a screenshot interactively' → Cmd+Shift+4"
echo ""
echo "4. Configure media keys (F7, F8, F9):"
echo "   - Settings → Keyboard → Sound and Media"
echo "   - Assign F7 to 'Previous track'"
echo "   - Assign F8 to 'Play (or play/pause)'"
echo "   - Assign F9 to 'Next track'"
echo ""
echo "5. Terminal copy/paste shortcuts:"
echo "   - Open Terminal → Menu → Preferences → Shortcuts"
echo "   - Set Copy to Cmd+C"
echo "   - Set Paste to Cmd+V"
echo "   (This also changes interrupt to Cmd+Shift+C)"
echo ""
echo "6. Disable touchpad acceleration (optional):"
echo "   - Open Tweaks → Mouse & Touchpad"
echo "   - Disable 'Touchpad Acceleration'"
echo ""
echo "7. Move Dock to bottom (optional):"
echo "   - Settings → Ubuntu Desktop → Dock → Position on Screen → Bottom"
echo ""
echo "You may need to log out and log back in for changes to take full effect."
echo ""
echo "To undo these changes:"
echo "  sudo systemctl stop keyd"
echo "  sudo systemctl disable keyd"
echo "  sudo rm /etc/keyd/default.conf"
echo ""
