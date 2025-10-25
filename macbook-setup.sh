cat > ~/macbook-setup-correct.sh << 'SCRIPT_END'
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

echo ""
echo "==================================="
echo "Setup Complete!"
echo "==================================="
echo ""
echo "What was configured:"
echo "  ✓ Swapped Command (⌘) and Control keys"
echo "  ✓ Now Cmd+C/Cmd+V work like on macOS!"
echo ""
SCRIPT_END

chmod +x ~/macbook-setup-correct.sh
~/macbook-setup-correct.sh
