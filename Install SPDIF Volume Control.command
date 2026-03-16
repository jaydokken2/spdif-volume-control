#!/bin/bash
# SPDIF Volume Control - Installer
# Double-click this file to install.

cd "$(dirname "$0")"

echo "=================================="
echo "  SPDIF Volume Control Installer"
echo "=================================="
echo ""

# Verify required files exist
if [ ! -f "SPDIFVolumePlugin.driver/Contents/MacOS/SPDIFVolumePlugin" ] || [ ! -f "spdif-forwarder" ]; then
    echo "Error: Required files are missing."
    echo "Make sure SPDIFVolumePlugin.driver and spdif-forwarder are in this folder."
    echo ""
    read -p "Press Enter to close..."
    exit 1
fi

echo "Installing requires administrator privileges."
echo ""

# Stage files to /tmp (avoids TCC restrictions on Desktop)
STAGE=/tmp/spdif_install_$$
rm -rf "$STAGE"
mkdir -p "$STAGE"
cp -R SPDIFVolumePlugin.driver "$STAGE/"
cp spdif-forwarder "$STAGE/"
cp com.spdifvolume.forwarder.plist "$STAGE/"

# Stop existing forwarder if running
sudo launchctl unload /Library/LaunchDaemons/com.spdifvolume.forwarder.plist 2>/dev/null

# Install plugin
sudo mkdir -p /Library/Audio/Plug-Ins/HAL
sudo rm -rf /Library/Audio/Plug-Ins/HAL/SPDIFVolumePlugin.driver
sudo cp -R "$STAGE/SPDIFVolumePlugin.driver" /Library/Audio/Plug-Ins/HAL/
sudo chown -R root:wheel /Library/Audio/Plug-Ins/HAL/SPDIFVolumePlugin.driver

# Install forwarder
sudo mkdir -p /usr/local/bin
sudo cp "$STAGE/spdif-forwarder" /usr/local/bin/
sudo chown root:wheel /usr/local/bin/spdif-forwarder
sudo chmod 755 /usr/local/bin/spdif-forwarder

# Install launchd plist
sudo cp "$STAGE/com.spdifvolume.forwarder.plist" /Library/LaunchDaemons/
sudo chown root:wheel /Library/LaunchDaemons/com.spdifvolume.forwarder.plist

# Clean up staging
rm -rf "$STAGE"

# Restart coreaudiod (this reloads the plugin)
echo "Restarting CoreAudio..."
sudo killall coreaudiod

# Wait for coreaudiod to restart and plugin to create ring buffer
sleep 3

# Start forwarder after plugin is ready
sudo launchctl load /Library/LaunchDaemons/com.spdifvolume.forwarder.plist

echo ""
echo "=================================="
echo "  Installation complete!"
echo "=================================="
echo ""
echo "Go to System Settings > Sound and select"
echo "'SPDIF Volume Control' as your output device."
echo ""
read -p "Press Enter to close..."
