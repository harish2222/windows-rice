---
name: alacritty
description: How to read, edit and verify the Alacritty terminal config; trigger when an agent touches its files.
license: MIT
---
# Alacritty Terminal Configuration
## Purpose
GPU-accelerated terminal using the shared Catppuccin Mocha rice: opacity 0.5, undecorated, maximized at launch, Agave Nerd Font Mono 15, xonsh shell.
## Config file inventory
| File | Purpose |
| --- | --- |
| alacritty.toml | Single source of truth: window, scrolling, shell, font, cursor and Catppuccin colors. |
## Editing rules
- Use the Edit tool with exact strings; never Python scripts and never AutoHotkey.
- Keep the Author/Project/Title header and the visual-uniformity comment intact.
- Preserve the shared palette: bg #1E1E2E, fg #CDD6F4, cursor/selection #F5E0DC.
- Do not change the shell path unless asked; xonsh loads the full rice rc.
## Safety constraints
- Never git push unless explicitly asked; no out-of-scope deletes; no installs.
- Secrets, machine identifiers and credential files are untouched.
- Back up alacritty.toml before overwriting it.
## Verification commands
- `alacritty --config-file C:\Users\haris\.config\alacritty\alacritty.toml --print-events` (dry parse).
- Launch `alacritty` and confirm opacity, font and color scheme render correctly.
## UI/UX notes
Minimal translucent Catppuccin Mocha frame. See ./DESIGN.md.
