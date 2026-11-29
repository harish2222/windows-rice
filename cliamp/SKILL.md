---
name: cliamp
description: How to read, edit and verify the CLIamp music player config; trigger when an agent touches its files.
license: MIT
---
<!-- Author -: HKDEVS / Project -: Window-Rice / Title -: Agent Guidance Skill -->
# CLIamp Music Player
## Purpose
Terminal music player using the shared look-and-feel system: catppuccin theme, 2x1 frame padding, 16-row bars visualizer and a visible help bar. Playback/provider settings stay at defaults.
## Config file inventory
| File | Purpose |
| --- | --- |
| config.toml | Look-and-feel keys only (theme, padding, visualizer, sample rate, buffer). |
| history.toml | Playback history. |
| playlists/, plugins/, themes/ | User data and custom themes incl. `apple-music.toml`. |
| cliamp.sock, cliamp.sock.pid | Runtime socket and PID - do not edit. |
## Editing rules
- Use the Edit tool with exact strings; never Python scripts and never AutoHotkey.
- Keep the Author/Project/Title header and the HOME-first config-dir note.
- This file must only contain look-and-feel keys; do not add playback/provider settings.
- Preserve `theme = "catppuccin"`, `vis_rows = 16` and `hide_help_bar = false`.
## Safety constraints
- Never git push unless explicitly asked; no out-of-scope deletes; no installs.
- Secrets, machine identifiers and credential files are untouched.
- Back up config.toml before overwriting it.
## Verification commands
- `cliamp --help` to confirm available CLI flags.
- Launch `cliamp` and confirm theme, visualizer and help bar render correctly.
## UI/UX notes
Catppuccin frame with 16-row bars visualizer. See ./DESIGN.md.
