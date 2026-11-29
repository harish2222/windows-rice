---
name: mossambi
description: How to read, edit and verify the Mossambi file manager config; trigger when an agent touches its files.
license: MIT
---
# Mossambi File Manager
## Purpose
Rust/egui file manager with a Tokyo Night glass aesthetic, gesture/hotkey wakeup, conversion presets and detailed explorer layout. Prefs version 2.
## Config file inventory
| File | Purpose |
| --- | --- |
| config.json | Theme, glass, opacity 0.94, gestures, explorer columns, animations, conversion presets. |
| exam_profiles.json | Saved exam/profile presets. |
## Editing rules
- Use the Edit tool with exact strings; never Python scripts and never AutoHotkey.
- Preserve `prefs_version: 2` and the full nested `animations` object.
- Keep `theme_mode: "tokyo_night"`, `glass_effect: "acrylic"` and `window_opacity: 0.94` unless asked.
- Do not change conversion presets (`conv_*`) without user approval; they affect output quality.
## Safety constraints
- Never git push unless explicitly asked; no out-of-scope deletes; no installs.
- Secrets, machine identifiers and credential files are untouched.
- Back up config.json before overwriting it.
## Verification commands
- Launch `mossambi` and confirm theme/opacity render correctly.
- `Get-Content C:\Users\haris\.config\mossambi\config.json` to inspect raw values.
## UI/UX notes
Tokyo Night acrylic glass with spring/snappy micro-interactions. See ./DESIGN.md.
