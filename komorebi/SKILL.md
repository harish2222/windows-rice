---
name: komorebi
description: How to read, edit and verify the Komorebi tiling WM config; trigger when an agent touches its files.
license: MIT
---
<!-- Author -: HKDEVS / Project -: Window-Rice / Title -: Agent Guidance Skill -->
# Komorebi Tiling Window Manager
## Purpose
Owns all tiling, layouts, workspaces, borders and per-app window rules. GlazeWM is only a hotkey layer over it; YASB renders the bar. Never give GlazeWM tiling duties.
## Config file inventory
| File | Purpose |
| --- | --- |
| applications.json | Per-app window rules (ignore/manage/tray_and_multi_window) by Exe/Class/Title. |
| komorebi-startup.ps1 | Guarded fallback start, wait-until-ready, YASB launch, app placement. |
| backups/, *.bak-* | Timestamped backups from prior edits. |
## Editing rules
- Use the Edit tool with exact strings; never Python scripts and never AutoHotkey.
- Keep the ownership boundary: komorebi tiles, GlazeWM binds keys, YASB draws the bar.
- Preserve the `komorebic state` readiness loop and the `-NoApps` switch in startup.ps1.
- Validate JSON after editing applications.json; `matching_strategy` values are case-sensitive.
## Safety constraints
- Never git push unless explicitly asked; no out-of-scope deletes; no installs.
- Secrets, machine identifiers and credential files are untouched.
- Back up any config before overwriting it; keep existing `.bak-*` files intact.
## Verification commands
- `komorebic state` to confirm the daemon is running and readable.
- `pwsh -NoProfile -File C:\Users\haris\.config\komorebi\komorebi-startup.ps1 -NoApps`.
- `komorebic reload-configuration` to apply JSON changes.
## UI/UX notes
Window geometry and gaps are owned here. See ./DESIGN.md for the design language.
