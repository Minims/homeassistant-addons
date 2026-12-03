# Changelog

## 2026.12.0

- Added: Support for `webrtc_ip` configuration option to force a specific local IP for WebRTC ICE host candidates ([#274](https://github.com/Minims/SomfyProtect2MQTT/issues/274))
- Fixed: HLS media sequence continuity across WebRTC reconnections to prevent stream drops on Somfy Outdoor Camera 2 ([#274](https://github.com/Minims/SomfyProtect2MQTT/issues/274))
- Optimized: Faster WebRTC reconnection backoff timing to minimize streaming interruption ([#274](https://github.com/Minims/SomfyProtect2MQTT/issues/274))
- Fixed: State merging for `device.status` and `device.doorlock_triggered` MQTT events ([#298](https://github.com/Minims/SomfyProtect2MQTT/issues/298))
- Updated: `aiortc` to 1.17.2
