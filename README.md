# SPDIF Volume Control

A macOS audio plugin that adds system volume control for USB SPDIF adapters.

USB SPDIF adapters typically don't support hardware volume control, so the macOS volume slider is disabled. This plugin creates a virtual audio device called **SPDIF Volume Control** that applies software volume adjustment and forwards the audio to your USB SPDIF adapter.

## Features

- System volume slider and keyboard volume keys work with your SPDIF speakers
- Mute button support
- Automatic USB SPDIF adapter detection (hot-plug support)
- Runs as a background service — starts automatically on boot

## Requirements

- macOS (tested on macOS 15 Sequoia)
- A USB SPDIF adapter (the plugin looks for a device named "USB SPDIF Adapter")

## Install

1. Double-click **Install SPDIF Volume Control.command**
2. Enter your administrator password when prompted
3. Go to **System Settings > Sound > Output** and select **SPDIF Volume Control**

## Uninstall

1. Double-click **Uninstall SPDIF Volume Control.command**
2. Enter your administrator password when prompted

## How It Works

The plugin consists of two components:

- **SPDIFVolumePlugin.driver** — A CoreAudio HAL plugin that creates a virtual output device with a working volume slider. Audio is adjusted by the volume setting and written to a shared memory ring buffer.
- **spdif-forwarder** — A background daemon that reads from the ring buffer and outputs to the real USB SPDIF adapter. It only activates when audio is playing and releases the device when idle.

## Files

```
Volume Widget/
├── Install SPDIF Volume Control.command    # Double-click to install
├── Uninstall SPDIF Volume Control.command  # Double-click to uninstall
├── SPDIFVolumePlugin.driver/               # CoreAudio HAL plugin bundle
├── spdif-forwarder                         # Audio forwarder daemon
├── com.spdifvolume.forwarder.plist         # LaunchDaemon config
└── README.md
```

## Troubleshooting

- **No sound:** Make sure "SPDIF Volume Control" is selected as the output device in System Settings > Sound, not "USB SPDIF Adapter" directly.
- **Device not appearing:** Try restarting CoreAudio by running `sudo killall coreaudiod` in Terminal.
- **USB adapter not detected:** The plugin looks for a device named "USB SPDIF Adapter". If your adapter has a different name, the forwarder won't find it.
