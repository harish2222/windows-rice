---
name: mpd
description: How to read, edit and verify the Music Player Daemon config; trigger when an agent touches its files.
license: MIT
---
# Music Player Daemon
## Purpose
Local-only MPD 0.24.x daemon on 127.0.0.1:6600 with WASAPI shared-mode output, album ReplayGain and FLAC/FFmpeg decoders. Separate from standalone kew/cliamp.
## Config file inventory
| File | Purpose |
| --- | --- |
| mpd.conf | Library paths, networking, replaygain, audio_output and decoder/input plugins. |
## Editing rules
- Use the Edit tool with exact strings; never Python scripts and never AutoHotkey.
- Keep the Author/Project/Title header and the start/test command comments intact.
- Preserve `bind_to_address "127.0.0.1"` - never expose MPD to the LAN.
- Keep `exclusive "no"` in the WASAPI output so other apps can play sound.
## Safety constraints
- Never git push unless explicitly asked; no out-of-scope deletes; no installs.
- Secrets, machine identifiers and credential files are untouched.
- Back up mpd.conf before overwriting it.
## Verification commands
- `mpd --no-daemon --stdout --verbose "C:/Users/haris/.config/mpd/mpd.conf"` (dry run).
- `mpc status` to confirm the daemon responds on port 6600.
## UI/UX notes
Headless daemon; no visual UI. No dedicated DESIGN.md.
