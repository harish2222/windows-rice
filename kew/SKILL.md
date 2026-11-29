---
name: kew
description: How to read, edit and verify the Kew music player config; trigger when an agent touches its files.
license: MIT
---
<!-- Author -: HKDEVS / Project -: Window-Rice / Title -: Agent Guidance Skill -->
# Kew Music Player
## Purpose
Terminal music player ("God Mode" binding set) with Catppuccin Mocha theme, frameless/focused layout, Sixel cover art, braille visualizer, crossfade, Discord RPC and chroma device support.
## Config file inventory
| File | Purpose |
| --- | --- |
| kewrc | Miscellaneous, colors, crossfade, cover, mouse, discord, chroma, visualizer, progress bar, key bindings. |
| layouts/ | Layout definitions. |
| themes/ | Theme files including catpuccin. |
## Editing rules
- Use the Edit tool with exact strings; never Python scripts and never AutoHotkey.
- Keep `theme=catpuccin` and `colorMode=0` (do not derive colors from album art).
- Preserve the frameless/focused flags (`hideLogo=0`, `hideHelp=0`, `hideFooter=0`).
- Keep the "Ultimate Binding Set": Space/p playPause, h/l prev/next, arrows seek/skip.
- Do not change Sixel cover or visualizer settings without user approval.
## Safety constraints
- Never git push unless explicitly asked; no out-of-scope deletes; no installs.
- Secrets, machine identifiers and credential files are untouched.
- Back up kewrc before overwriting it.
## Verification commands
- Launch `kew` and confirm theme, cover art and visualizer render correctly.
- Check `Get-Content C:\Users\haris\.config\kew\kewrc` for the `[key bindings]` block.
## UI/UX notes
Frameless Catppuccin Mocha with Sixel covers. See ./DESIGN.md.
