---
name: rio
description: How to read, edit and verify the Rio terminal config; trigger when an agent touches its files.
license: MIT
---
# Rio Terminal Configuration
## Purpose
GPU-accelerated Rio terminal with Catppuccin Mocha, Mononoki Nerd Font 15, 0.6 opacity with blur, disabled decorations, xonsh shell and 100k-line scrollback.
## Config file inventory
| File | Purpose |
| --- | --- |
| config.toml | Window, fonts, Catppuccin colors, performance, shell, editor, cursor, keybindings, platform PATH. |
## Editing rules
- Use the Edit tool with exact strings; never Python scripts and never AutoHotkey.
- Keep the Author/Project/Title header and the Catppuccin Mocha section banner.
- Preserve `opacity = 0.6`, `blur = true`, `decorations = "Disabled"` and `performance = "High"`.
- Keep the xonsh shell path and the `PATH=` platform env-var entry intact.
## Safety constraints
- Never git push unless explicitly asked; no out-of-scope deletes; no installs.
- Secrets, machine identifiers and credential files are untouched.
- Back up config.toml before overwriting it.
## Verification commands
- `Get-Content C:\Users\haris\.config\rio\config.toml` to inspect values.
- Launch `rio` and confirm opacity, font and shell render correctly.
## UI/UX notes
Translucent Catppuccin Mocha frame with Mononoki Nerd Font. See ./DESIGN.md.
