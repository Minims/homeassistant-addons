# Changelog

## 2027.1.0a (dev)

- Request a WebRTC keyframe before the first video packet when the camera advertises a single primary video source. This experimental change targets FHD startup stalls on Outdoor Cameras ([#302](https://github.com/Minims/SomfyProtect2MQTT/issues/302)).
- Debug logs identify whether the request used the SDP offer or incoming RTP. If FHD still stalls, select HD in Somfy Protect.

## 2026.12.10

- Fix installation and update failures on amd64 and aarch64 caused by incompatible Alpine musl packages ([#334](https://github.com/Minims/SomfyProtect2MQTT/issues/334), [#335](https://github.com/Minims/SomfyProtect2MQTT/issues/335)).
- This add-on packaging update uses SomfyProtect2MQTT 2026.12.9.

## 2026.12.9

- Send WebRTC keep-alives every 30 seconds during live video to address periodic interruptions ([#322](https://github.com/Minims/SomfyProtect2MQTT/issues/322)).
- Log the reported cause of remote hang-ups when available.

## 2026.12.8

- Reconnect the WebSocket after Somfy refreshes the access token to prevent live view failures across cameras ([#328](https://github.com/Minims/SomfyProtect2MQTT/issues/328)).
- Wait for active streams, negotiations and retries to finish before reconnecting.

## 2026.12.7

- Fix the stale build argument that installed SomfyProtect2MQTT 2026.12.2 instead of 2026.12.6 ([#329](https://github.com/Minims/SomfyProtect2MQTT/issues/329)).
- Add-on packaging release: keep source tag 2026.12.6 and bump the add-on version to trigger a rebuild for existing installations.

## 2026.12.6

- Preserve authenticated delayed ICE consent replies while retaining validation and the 30-second expiry (#297).
- Avoid unsupported videophone STOP requests and report rejected snapshot refreshes without publishing stale images.
- Preserve existing streams on identical repeated offers and complete cleanup when negotiation is cancelled.
- Add ICE receive counters and repeated-offer diagnostics. Remote hang-ups around 61 seconds remain under investigation (#322).

## 2026.12.6c (dev)

- Preserve the existing peer and HLS stream when an identical offer repeats for the same active WebRTC session (#297).
- Add pseudonymized debug decisions to distinguish repeated offers from changed SDP during negotiation, without exposing SDP contents.
- Preserve negotiation failure cleanup for malformed offers and complete peer/HLS cleanup if a session replacement is cancelled.
- Keep existing consent validation and recovery behavior. Remote hang-ups around 61 seconds remain under investigation (#322).

## 2026.12.6b (dev)

- Add selected ICE pair and overall transport receive counters to debug logs, with a pseudonymized pair reference (#297). Compare successive samples to investigate the media path when consent replies stop.
- Preserve consent validation, the 30-second expiry and automatic reconnect behavior. The cause of missing consent replies remains under investigation.

## 2026.12.6a (dev)

- Keep earlier ICE consent transactions pending while sending new checks, so authenticated replies delayed beyond two seconds can renew consent. Preserve the 30-second consent expiry, single transmissions and cleanup at STOP (#297).
- Avoid the unsupported REST stop call for identified videophones with an unset backend. Preserve existing behavior for unknown devices and Evostream.
- Log a clear warning when a videophone rejects manual snapshot refresh with HTTP 400. Do not publish an old image or remove snapshot controls based solely on that response.

## 2026.12.5

- Preserve the HLS playlist and recent segments across automatic WebRTC reconnects. STOP still withdraws the playlist immediately.
- Accept authenticated Somfy consent responses delayed up to two seconds while preserving 30-second consent expiry and immediate authenticated revocation.
- Reset retry attempts after sustained video, ignore redundant starts while streaming and release announced sessions before retrying an offer timeout.
- Keep recent decoded frames under encoder overload and publish the stream switch state explicitly.
- Reject stream starts when the device API explicitly reports a closed privacy shutter, without opening it automatically (#297).
- Add pseudonymized session diagnostics for ignored hang-ups. The roughly 30-second and 61-second disconnects remain under investigation (#297, #322).

## 2026.12.5c (dev)

- Allow authenticated Somfy ICE consent replies up to two seconds while preserving the 30-second consent expiry and immediate revocation on authenticated 403 replies (#317).
- Send a hang-up for accepted WebRTC sessions before retrying when no offer arrives (#297).

## 2026.12.5b (dev)

- Reset the retry budget after 15 seconds of published WebRTC video so repeated 30-second disconnects can recover (#317).
- Keep the latest decoded video frames when the encoder queue is full.
- Publish the stream switch state explicitly and reset it to OFF after an add-on restart.
- Distinguish missing, late, invalid and error STUN responses in debug logs without exposing ICE credentials.

## 2026.12.5a (dev)

- Keep up to eight HLS segments available across WebRTC reconnects for up to 15 seconds after the last publication. STOP still withdraws the playlist immediately (#317).
- Ignore repeated `stream_start` commands while WebRTC video is fresh.
- Log the selected ICE route, STUN counters, video frame age and keep-alive replies in debug mode, plus session duration on remote hang-up.

## 2026.12.4

- Correct audio drift that could cause the HLS muxer to reject consecutive segments and freeze live video (#317).

## 2026.12.3

- Keep ICE candidates received between a session announcement and its offer, and log ignored offers in debug mode (#297, #311).
- Include the WebRTC recovery, diagnostics, streaming and video backend improvements from the 2026.12.3 development releases.

## 2026.12.3d (dev)

- Refresh the selected camera one second after changing its video backend. Publish the backend reported by Somfy and check again two seconds later if it still differs (#311).
- Ignore backend state messages echoed by MQTT after reconnection.

## 2026.12.3c (dev)

- Log RTP routing by payload type, SRTP and parsing errors, and RTCP sender counts in debug mode on failure or manual stop (#302).
- HD remains the workaround for Outdoor Cameras affected by the FHD issue.

## 2026.12.3b (dev)

- Recover the WebSocket after a confirmed ICE failure followed by a session announcement timeout, or after confirmed ICE failures across cameras on the same connection (#305).
- Keep video negotiation, RTP totals and decoder errors visible in debug logs by omitting individual RTP packet traces (#302).
- HD remains the workaround for affected Outdoor Cameras when FHD stalls.

## 2026.12.3a (dev)

- Fix session ownership so STOP and late offers cannot restart or replace the current stream.
- Retry failed sessions with a bounded budget that resets after a session delivers video and lasts 45 seconds.
- Expire stalled HLS playlists after 15 seconds, retain advertised segments during reconnection, and mark timeline discontinuities.
- Reject empty or audio-only HLS segments and correct audio timing after an input pause.
- Restore requested streams after WebSocket READY using the current token.
- Add bounded WebSocket recovery after repeated ICE failures with successful STUN discovery and no incoming checks or responses, while protecting other active streams.
- Correct DTLS role negotiation and target keyframe requests at the primary video SSRC when RTX is used.
- Add debug diagnostics for negotiated video formats, RTP statistics and decoded frame dimensions.
- Full HD on affected Outdoor Cameras still requires hardware validation. HD remains the confirmed workaround.

## 2026.12.2

- Fixed: Redact OAuth refresh tokens and token dict dumps from logs
- Fixed: Align ICE host candidate filter with aioice rules for WebRTC compatibility
- Fixed: Drop insecure SSL `verify=False` retry on all hosts (video.myfox.io now uses pinned root CA)
- Fixed: Skip HA OS hassio bridge interface in WebRTC ICE candidates
- Fixed: Stop WebRTC loop for videophones on `stream_stop` MQTT message
- Fixed: Working PLI, stable-session retry budget, cleanup on video timeout

## 2026.12.1

- Fixed: Automatically fallback and retry with `verify=False` on video endpoints (`video.myfox.io`) when facing self-signed SSL certificate issues ([#297](https://github.com/Minims/SomfyProtect2MQTT/issues/297))
- Fixed: Isolate device event fetching failures in `update_devices_status` so a single failing video doorbell event request never blocks state updates for other devices ([#297](https://github.com/Minims/SomfyProtect2MQTT/issues/297))

## 2026.12.0

- Added: Support for `webrtc_ip` configuration option to force a specific local IP for WebRTC ICE host candidates ([#274](https://github.com/Minims/SomfyProtect2MQTT/issues/274))
- Fixed: HLS media sequence continuity across WebRTC reconnections to prevent stream drops on Somfy Outdoor Camera 2 ([#274](https://github.com/Minims/SomfyProtect2MQTT/issues/274))
- Optimized: Faster WebRTC reconnection backoff timing to minimize streaming interruption ([#274](https://github.com/Minims/SomfyProtect2MQTT/issues/274))
- Fixed: State merging for `device.status` and `device.doorlock_triggered` MQTT events ([#298](https://github.com/Minims/SomfyProtect2MQTT/issues/298))
- Updated: `aiortc` to 1.17.2

## 2026.11.8

- Fixed: Match H264 fmtp lines by payload type from `a=rtpmap` instead of a substring test ([#274](https://github.com/Minims/SomfyProtect2MQTT/issues/274))
- Fixed: Cache video and audio stream parameters so HLS segments no longer wait on the frame queues ([#274](https://github.com/Minims/SomfyProtect2MQTT/issues/274))
- Fixed: Return `503` with `Retry-After` for an empty HLS playlist instead of an empty `200` response ([#274](https://github.com/Minims/SomfyProtect2MQTT/issues/274))
- Fixed: Send an initial keyframe request (PLI) when the WebRTC connection is established ([#274](https://github.com/Minims/SomfyProtect2MQTT/issues/274))
- Fixed: Keep the camera's advertised H264 profile-level-id in SDP offers instead of forcing Baseline ([#274](https://github.com/Minims/SomfyProtect2MQTT/issues/274))
- Fixed: Handle `stream_stop` for WebRTC backends by closing the session and cancelling reconnect ([#274](https://github.com/Minims/SomfyProtect2MQTT/issues/274))
- Fixed: Wrap `schedule.run_pending()` so a single job failure no longer kills the polling thread ([#277](https://github.com/Minims/SomfyProtect2MQTT/issues/277))
- Fixed: Isolate per-device processing in `update_devices_status` so one device error does not block the rest ([#277](https://github.com/Minims/SomfyProtect2MQTT/issues/277))
- Fixed: Publish telemetry fields (battery, temperature, rlink_quality) from WebSocket `device.status` events ([#277](https://github.com/Minims/SomfyProtect2MQTT/issues/277))
- Updated: `aiortc` to 1.17.0, `pyyaml` to 6.0.4, `python-ffmpeg-video-streaming` to 0.1.17 and `pylint` to 4.1.5
- Updated: GitHub Actions to `actions/checkout` v7, `astral-sh/setup-uv` v10 and Docker actions v4/v7

## 2026.11.6

- Updated: Pin SomfyProtect2MQTT to the 2026.11.6 release

## 2026.11.5 (dev)

- Fixed: Retry server-initiated WebRTC hang-ups with bounded 2, 5 and 15 second backoff
- Fixed: Cancel stale WebRTC retries when a newer session starts or the add-on shuts down
- Fixed: Align HLS audio startup with the first decoded video frame
- Fixed: Limit repeated H264 startup warnings while preserving other decoder errors
- Added: Document go2rtc AAC-to-Opus audio conversion for WebRTC playback

## 2026.11.4 (dev)

- Fixed: Use matching video frame and encoder time bases so HLS segments have correct playback timing
- Fixed: Send HTTP content lengths for HLS playlists and segments to avoid premature-end errors in players
- Fixed: Drain queued audio frames and render timestamps outside the network event loop to preserve synchronization under load
- Added: Live HLS timing, audio/video synchronization and HTTP response tests in addon image builds

## 2026.11.3 (dev)

- Updated: Pin SomfyProtect2MQTT 2026.11.3 and validate the Python 3.14 runtime
- Fixed: Serialize WebRTC shutdown and drain pending asynchronous tasks before closing the event loop
- Fixed: Keep generated configuration and the Somfy token in persistent `/data` storage
- Fixed: Preserve special characters in MQTT credentials and stop printing configuration secrets
- Fixed: Build the native CRC32C extension and use the current s6 user bundle directory
- Added: Startup regression tests and amd64/arm64 image checks, including native HLS codecs

## 2026.11.2 (dev)

- Fixed: Replace deprecated `build.yaml` with Dockerfile build settings and migrate the `addon_config` map type to `app_config`, preserving the mount path

## 2026.11.1 (dev)

- Updated: Add-on base image from `20.0.1` to `21.0.10` for amd64 and aarch64
- Added: MQTT availability reporting when the Somfy API cannot be reached, with recovery when connectivity returns
- Fixed: Isolate WebRTC sessions and reset HLS resources after hangup so streaming can restart

## 2026.11.0 (dev)

- Added: SOS button per site in Home Assistant using Somfy's silent panic mode
- Fixed: Preserve the triggered alarm state during periodic refreshes while an alarm is in progress ([#272](https://github.com/Minims/SomfyProtect2MQTT/pull/272))
- Fixed: Prevent outdated API responses from overwriting newer alarm or security events during concurrent updates

## 2026.10.0

- Added: Expose history attributes through MQTT JSON attributes
- Fixed: Publish history events from oldest to newest

## 2026.9.0

- Added: Expose device MAC connections in Home Assistant MQTT discovery
- Added: Associate Somfy badges with Bluetooth devices using `homeassistant_config.device_macs`
- Fixed: Distinguish Bluetooth addresses from network MAC connections
- Fixed: Invalid generated YAML when configuring badge Bluetooth addresses

## 2026.8.3

- Fixed: config folder permission error and rate-limit lock contention ([#268](https://github.com/Minims/SomfyProtect2MQTT/pull/268))

## 2026.8.2

- Fixed: Migrate existing numeric alarm codes to text without blocking add-on updates

## 2026.8.1

- Fixed: WebRTC streaming stability by reusing the site's TURN credential ([#263](https://github.com/Minims/SomfyProtect2MQTT/pull/263))
- Fixed: Preserve leading zeroes in Home Assistant alarm codes ([#266](https://github.com/Minims/SomfyProtect2MQTT/pull/266))

## 2026.8.0

- Fixed: go2rtc HLS segment generation
- Added: Configurable HLS server host and port

## 2026.4.0

- Fixed: SSO fallback on OAuth refresh errors

## 2026.3.1

- Fixed: Somfy SSO token rate-limit handling (retry-after honored, retry/backoff, improved logs)
- Fixed: MQTT startup broker connection context logging (host/port/ssl) with clearer init failure

## 2026.3.0

- Refactor: Major codebase refactor
- Fixed: Issues [#241](https://github.com/Minims/SomfyProtect2MQTT/issues/241), [#240](https://github.com/Minims/SomfyProtect2MQTT/issues/240), [#239](https://github.com/Minims/SomfyProtect2MQTT/issues/239)

## 2026.1.1

- Fixed: Boolean conversion [#236](https://github.com/Minims/SomfyProtect2MQTT/issues/236)

## 2026.1.0

- Fixed: No file descriptor available
- Fixed: Manually trigger alarm
- Breaking: WebRTC stream changed from MJPEG to HLS with audio
- Added: HLS stream for WebRTC cameras (`http://0.0.0.0:8090/<device_id>/playlist.m3u8`)

## 2025.12.4

- Fixed: WebRTC stream errors

## 2025.12.3

- Fixed: Authentication issue

## 2025.12.2

- Added: WebRTC stream support

## 2025.12.1

- Changed: Use MQTT Home Assistant Addon by default if MQTT config is missing
- Improved: Async updates for Site & Devices actions
- Added: DoorLock, update device on lock/unlock trigger
- Fixed: IndoorCamera night vision

## 2025.12.0

- Added: DoorLock, more sensors

## 2025.7.0

- Fixed: VisioPhone, write video to media folder

## 2025.3.0

- Added: Video backend change option
- Fixed: Somfy API breaking change (LINK Update 2.13.0)

## 2025.2.2

- Fixed: Config directory for go2rtc & echo
- Improved: History, first run publishes old messages

## 2025.2.1c

- Fixed: musl alpine dependency

## 2025.2.1b

- Fixed: Test armv7 libjxl

## 2025.2.1a

- Fixed: Installation/upgrade issue

## 2025.2.0

- Fixed: Restore 2025.1.0 version with x86_64 fix
- Added: Smoke binary sensor

## 2025.1.5

- Rolled back: Use SomfyProtect2MQTT 2024.9.0
- Changed: Moved to SomfyProtect2MQTT-dev

## 2025.1.0

- Added: Videophone (ringing, snapshot, open gate, etc.)
- Added: History
- Added: Video events
- Improved: VisioPhone, write clips and snapshots to media folder
- Fixed: Use asyncio for websocket

## 2024.9.0

- Fixed: Resubscribe to all topics on MQTT reconnect

## 2024.3.0

- Fixed: Remove human_detect_enabled
- Changed: Set version to 2024.3.0
- Added: Device class motion for PIR, safety for IntelliTag

## 2024.1.0

- Fixed: Default value for update_available

## 2023.12.2

- Fixed: Immediate alarm status on update

## 2023.12.1

- Fixed: Reduce WebSocket restart time

## 2023.12.0

- Improved: WebSocket
- Updated: Requirements

## 2023.11.0

- Fixed: Do not request snapshot if shutter is closed

## 2023.10.0

- Added: Camera streaming via MQTT Camera or WebRTC Camera (go2rtc)

## 2023.9.4

- Fixed: CPU load

## 2023.9.3

- Fixed: MQTT True/False command
- Fixed: Restart process on failure

## 2023.9.2

- Fixed: supported_features to 14 ([#55](https://github.com/Minims/SomfyProtect2MQTT/issues/55))
  - Manual intervention required: Remove alarm device, restart addon, update Lovelace entity & automation

## 2023.9.1

- Fixed: Siren buttons
- Added: Beta video streaming ([Video Streaming](https://github.com/Minims/SomfyProtect2MQTT#video-streaming))

## 2023.8.3

- Added: Watermark on snapshot

## 2023.8.2

- Added: Siren buttons
- Updated: MQTT for HA 2023.8.0
- Improved: WebSocket

## 2023.8.1

- Fixed: Load issue
- Changed: Retain all MQTT messages

## 2023.8.0

- Improved: WebSocket messages

## 2023.7.0

- Updated: Requirements
- Fixed: Installation failure (PyYaml)

## 2023.6.1

- Cleaned: Old binary_sensor device_lost

## 2023.6.0

- Changed: Versioning to 2023.6.0
- Added: Detailed logs for debugging
- Updated: Requirements
- Added: Scenarios in logs for future features
- Improved: WebSocket
- Breaking: device_lost binary_sensor updated to device_tracker
- Fixed: Typo in device_lost/presence

## 0.2.9

- Fixed: ambient_light_threshold & smart_alarm_duration

## 0.2.8

- Fixed: smart_alarm_duration & lighting_trigger

## 0.2.7

- Changed: Wait 2 sec to update device after action
- Added: GET scenarios-core & scenario (future use)
- Updated: README
- Added: Reboot/Halt button for Camera and Link
- Fixed: smart_alarm_duration

## 0.2.6

- Updated: Device after action
- Updated: shutter_state switch
- Fixed: lighting_state switch
- Updated: lighting_state
- Added: New sensors/switches
- Added: Generic update device
- Added: User API calls and model
- Updated: Action list
- Changed: Version to 0.2.6
- Removed: signal_strength device_class on % signal

## 0.2.5

- Added: Debug log on Site and Devices
- Added: interndoor type

## 0.2.4

- Fixed: security.level.change

## 0.2.3

- Fixed: battery_low

## 0.2.2

- Fixed: recalibration_required

## 0.2.1

- Data: IntelliTag motion sensor (alpha)
- Fixed: Update device/site

## 0.2.0

- Fixed: IntelliTag door type
- Fixed: Camera video type
- Added: Somfy One/One+
- Improved: Logging

## 0.1.9.8

- Updated: Add-on to new S6 ([S6 Overlay Base Images](https://developers.home-assistant.io/blog/2022/05/12/s6-overlay-base-images/))

## 0.1.9

- Added: New entities
- Fixed: WebSocket refresh token
- Added: Motion sensor when alarm is triggered

## 0.1.8

- Added: MQTT SSL
- Updated: SomfyProtect2MQTT

## 0.1.7

- Fixed: request_token

## 0.1.6

- Added: Manual snapshot mode
- Added: Old MyFox security camera
- Added: Smoke detector
- Added: Extender
- Changed: Default code value to 0

## 0.1.5

- Fixed: homeassistant_config schema

## 0.1.4

- Updated: SomfyProtect2MQTT 0.1.3
- Fixed: Outdoor camera snapshot
- Added: Setup code on alarm panel
- Allowed: Disable code on arm/disarm

## 0.1.3

- Updated: SomfyProtect2MQTT 0.1.2
- Fixed: Stop alarm
- Fixed: Trigger alarm
- Do not publish unwanted devices

## 0.1.2

- Added: build.json file (thanks @Minims)

## 0.1.1

- Changed: tar link

## 0.1.0

- Renamed: Addon to "SomfyProtect2MQTT-dev"
- Rewritten: Major code changes (thanks @Minims)
- Based on dev branch
- Added: Logo, icon, changelog, docs

## 0.0.1 to 0.0.4

- Initial version with minor fixes
