---
name: yasb
description: How to read, edit and verify the YASB status bar config; trigger when an agent touches its files.
license: MIT
---
<!-- Author -: HKDEVS / Project -: Window-Rice / Title -: Agent Guidance Skill -->
# YASB Status Bar Configuration
## Purpose
Top status bar with adaptive layout, 32px height, native komorebi widgets, clock/media/cava center cluster and right-side system grouper. Live reload is enabled for config and stylesheet.
## Config file inventory
| File | Purpose |
| --- | --- |
| config.yaml | Bar definition, widget left/center/right clusters, watch_config/watch_stylesheet. |
| styles.css | Root variables, acrylic policy and theme blocks. |
| yasb_colors.css, rangalipi-options.css | Palette and option stylesheets. |
| alarms.json, saka-state.json | Widget state data. |
| DESIGN.md | Existing UI/UX design principles (do not overwrite). |
| tools/, themes/, assets/, configs/ | Helper binaries, palettes and assets. |
## Editing rules
- Use the Edit tool with exact strings; never Python scripts and never AutoHotkey.
- Keep `watch_config: true` and `watch_stylesheet: true` so edits hot-reload.
- Preserve `blur_effect.enabled: false`; readability comes from the opaque glass rail.
- Do NOT overwrite the existing DESIGN.md; extend it with the Edit tool if needed.
## Safety constraints
- Never git push unless explicitly asked; no out-of-scope deletes; no installs.
- Secrets, machine identifiers and credential files are untouched.
- Back up config.yaml and styles.css before overwriting them.
## Verification commands
- `yasb --reload` to apply config changes (or rely on live watch).
- `Get-Content C:\Users\haris\.config\yasb\config.yaml` to inspect the bar definition.
## UI/UX notes
Acrylic glass, adaptive layout, Catppuccin palette. See ./DESIGN.md (existing).
