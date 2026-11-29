---
name: zellij
description: How to read, edit and verify the Zellij multiplexer config; trigger when an agent touches its files.
license: MIT
---
# Zellij Workspace Multiplexer
## Purpose
Catppuccin Mocha / Latte auto-swap multiplexer with pwsh7 default shell, vi-style hjkl pane/tab navigation, stacked tab bar, pane frames and `clear-defaults=true` custom keybinds.
## Config file inventory
| File | Purpose |
| --- | --- |
| config.kdl | `general` block + `keybinds` modes (locked, pane, tab, resize, move, scroll, search, session, shared). |
| config/, data/ | Per-session config and runtime data. |
## Editing rules
- Use the Edit tool with exact strings; never Python scripts and never AutoHotkey.
- Keep the Author/Project/Title header and `keybinds clear-defaults=true`; bindings are fully explicit.
- Preserve `theme "catppuccin-mocha"` and `theme_light "catppuccin-latte"`.
- Keep the `default_shell "C:/Program Files/PowerShell/7/pwsh.exe"` and hjkl pane/tab bindings.
## Safety constraints
- Never git push unless explicitly asked; no out-of-scope deletes; no installs.
- Secrets, machine identifiers and credential files are untouched.
- Back up config.kdl before overwriting it.
## Verification commands
- `zellij setup --check` to validate the KDL config syntax.
- `zellij` to launch and confirm theme, shell and keybindings work.
## UI/UX notes
Catppuccin Mocha panes with rounded corners and vi-style navigation. See ./DESIGN.md.
