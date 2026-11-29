---
name: glazewm
description: How to read, edit and verify the GlazeWM hotkey-layer config; trigger when an agent touches its files.
license: MIT
---
<!-- Author -: HKDEVS / Project -: Window-Rice / Title -: Agent Guidance Skill -->
# GlazeWM Hotkey Layer
## Purpose
GlazeWM 3.10.1 owns ONLY global hotkeys and komorebi lifecycle; a catch-all ignore rule keeps it from tiling. All bindings shell out to `komorebic` via `silent-run`.
## Config file inventory
| File | Purpose |
| --- | --- |
| config.yaml | General lifecycle, gaps, window effects, workspaces, binding_modes, keybindings. |
| config.template.yaml | Reference template. |
| config.yaml.bak-* | Timestamped backups - preserve them. |
## Editing rules
- Use the Edit tool with exact strings; never Python scripts and never AutoHotkey.
- Keep the ownership comment: komorebi tiles, GlazeWM binds keys, YASB draws the bar.
- Preserve the catch-all `window_rules` (`match: [{}]` + `commands: ["ignore"]`).
- Key names use GlazeWM's set: `oem_comma`/`oem_period` (NOT `comma`/`period`), `oem_tilde`, `print_screen`.
- Keep resize mode: `alt+r` enters, hjkl/arrows resize edges, Shift variants resize axis.
## Safety constraints
- Never git push unless explicitly asked; no out-of-scope deletes; no installs.
- Secrets, machine identifiers and credential files are untouched.
- Back up config.yaml before overwriting it; keep existing `.bak-*` files.
## Verification commands
- `glazewm --check-config` (or `glazewm -c C:\Users\haris\.config\glazewm\config.yaml --validate`) if supported.
- Reload live: `komorebic` bindings apply after `glazewm reload`; verify with `alt+h`/`alt+r`.
## UI/UX notes
Neutral visuals; geometry belongs to komorebi. See ./DESIGN.md.
