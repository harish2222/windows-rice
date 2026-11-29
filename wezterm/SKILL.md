---
name: wezterm
description: How to read, edit and verify the WezTerm terminal config; trigger when an agent touches its files.
license: MIT
---
# WezTerm Terminal Configuration
## Purpose
Lua-configured WezTerm with Catppuccin Mocha on Windows 11 Acrylic (0.90 opacity), OpenGL renderer, Agave Nerd Font Mono 15, maximized focus and custom pane/tab keybinds.
## Config file inventory
| File | Purpose |
| --- | --- |
| wezterm.lua | Single config: renderer, fonts, cursor, colors, tab bar, keys, `gui-startup` maximize hook. |
## Editing rules
- Use the Edit tool with exact strings; never Python scripts and never AutoHotkey.
- Keep the Author/Project/Title header and the visual-uniformity comments.
- Preserve `color_scheme = "Catppuccin Mocha"`, `win32_system_backdrop = "Acrylic"` and `window_background_opacity = 0.90`.
- Keep the `SteadyUnderline` cursor, 8px padding and the Ctrl+Alt+O opacity toggle.
## Safety constraints
- Never git push unless explicitly asked; no out-of-scope deletes; no installs.
- Secrets, machine identifiers and credential files are untouched.
- Back up wezterm.lua before overwriting it.
## Verification commands
- `wezterm --config-file C:\Users\haris\.config\wezterm\wezterm.lua show-config`.
- Launch `wezterm` and confirm font, opacity and colors render as expected.
## UI/UX notes
Acrylic glass Catppuccin Mocha frame. See ./DESIGN.md.
