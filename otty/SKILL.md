---
name: otty
description: How to read, edit and verify the Otty terminal config; trigger when an agent touches its files.
license: MIT
---
<!-- Author -: HKDEVS / Project -: Window-Rice / Title -: Agent Guidance Skill -->
# Otty Terminal Configuration
## Purpose
Otty 1.6.x terminal on Windows 11 using the flat "clear" theme (neutral black chrome, 0.5 opacity, no acrylic tint), Agave Nerd Font Mono 15 and a large profile set.
## Config file inventory
| File | Purpose |
| --- | --- |
| config.toml | Flat documented keys only: theme, shell `nu`, fonts, cursor, opacity, keybinds, profiles. |
| profiles/*.toml | 9 UUID profiles plus `hkdevs-pwsh7.toml` and `hkdevs-xonsh.toml`. |
| themes/, fonts/, recipes/ | Theme, font and recipe assets. |
## Editing rules
- Use the Edit tool with exact strings; never Python scripts and never AutoHotkey.
- Keep the Author/Project/Title header and the warning comment: only flat documented keys are valid.
- `gpu_acceleration`, `material`, `blur`, `line-height` are NOT config keys - they belong in `.ottytheme` files.
- Preserve `theme = "clear"` and `auto-theme-dark-mode = false`; do not set a custom theme file.
## Safety constraints
- Never git push unless explicitly asked; no out-of-scope deletes; no installs.
- Secrets, machine identifiers and credential files are untouched.
- Back up config.toml before overwriting it.
## Verification commands
- `Get-Content C:\Users\haris\.config\otty\config.toml` to inspect values.
- Launch `otty` and confirm opacity, profile and font render as expected.
## UI/UX notes
Translucent neutral-black chrome at 0.5 opacity. See ./DESIGN.md.
