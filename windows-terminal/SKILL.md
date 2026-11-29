---
name: windows-terminal
description: How to read, edit and verify Windows Terminal settings; trigger when an agent touches its files.
license: MIT
---
# Windows Terminal Settings
## Purpose
Windows Terminal host config: maximized-focus launch, Catppuccin Mocha default profile, Agave Nerd Font Mono 15, doubleUnderscore cursor, 88% acrylic opacity and hidden profiles for kew/cliamp music.
## Config file inventory
| File | Purpose |
| --- | --- |
| settings.json | `$schema` header, keybindings, `profiles.defaults` and per-profile list. |
## Editing rules
- Use the Edit tool with exact strings; never Python scripts and never AutoHotkey.
- Preserve JSONC validity (the `$schema`/`$help`/`$comment` keys are allowed).
- Keep `colorScheme: "Catppuccin Mocha"`, `opacity: 88`, `useAcrylic: true` and `padding: "8"` in defaults.
- Do not change profile GUIDs; they are referenced by `defaultProfile` and external launchers.
## Safety constraints
- Never git push unless explicitly asked; no out-of-scope deletes; no installs.
- Secrets, machine identifiers and credential files are untouched.
- Back up settings.json before overwriting it.
## Verification commands
- `Get-Content C:\Users\haris\.config\windows-terminal\settings.json` to inspect values.
- Launch `wt.exe` and confirm the default profile, font and opacity render correctly.
## UI/UX notes
Catppuccin Mocha at 88% acrylic, 8px padding. See ./DESIGN.md.
