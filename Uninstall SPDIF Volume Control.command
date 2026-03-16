#!/bin/bash
# SPDIF Volume Control - Uninstaller
# Double-click this file to uninstall.

echo "=================================="
echo "  SPDIF Volume Control Uninstaller"
echo "=================================="
echo ""
echo "This will remove SPDIF Volume Control from your system."
echo ""
read -p "Are you sure? (y/N) " confirm

if [ "$confirm" != "y" ] && [ "$confirm" != "Y" ]; then
    echo "Cancelled."
    echo ""
    read -p "Press Enter to close..."
    exit 0
fi

echo ""
echo "Uninstalling requires administrator privileges."
echo ""

# Stop and unload forwarder
sudo launchctl unload /Library/LaunchDaemons/com.spdifvolume.forwarder.plist 2>/dev/null

# Remove files
sudo rm -rf /Library/Audio/Plug-Ins/HAL/SPDIFVolumePlugin.driver
sudo rm -f /usr/local/bin/spdif-forwarder
sudo rm -f /Library/LaunchDaemons/com.spdifvolume.forwarder.plist

# Clean up shared memory file
sudo rm -f /var/folders/zz/zyxvpxvq6csfxvn_n00000s800006_/T/spdif_volume_ring 2>/dev/null

# Restart coreaudiod
echo "Restarting CoreAudio..."
sudo killall coreaudiod

echo ""
echo "=================================="
echo "  Uninstallation complete."
echo "=================================="
echo ""
echo "SPDIF Volume Control has been removed."
echo ""
read -p "Press Enter to close..."
