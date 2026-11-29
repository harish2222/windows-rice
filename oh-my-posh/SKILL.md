---
name: oh-my-posh
description: How to read, edit and verify Oh-My-Posh prompt themes; trigger when an agent touches its files.
license: MIT
---
# Oh-My-Posh Prompt Themes
## Purpose
Two prompt themes: Catppuccin Mocha (powerline: session/path/git/status; execution time/clock on right) and half-life (used by Windows PowerShell 5.1 profile).
## Config file inventory
| File | Purpose |
| --- | --- |
| catppuccin-mocha.omp.json | v3 theme: powerline segments, Nerd glyphs, Catppuccin hex palette. |
| half-life.omp.json | Alternate theme referenced by `$env:POSH_THEME` in windows-powershell. |
## Editing rules
- Use the Edit tool with exact strings; never Python scripts and never AutoHotkey.
- Keep `version: 3` and the `$schema` URL intact.
- Preserve the powerline glyphs (`\ue0b0`, `\uf126`, `\uf046`, `\uf044`) and Catppuccin hex values.
- Keep the 500 ms execution-time threshold and `15:04:05` clock format unless asked.
## Safety constraints
- Never git push unless explicitly asked; no out-of-scope deletes; no installs.
- Secrets, machine identifiers and credential files are untouched.
- Back up any theme file before overwriting it.
## Verification commands
- `oh-my-posh print preview --config C:\Users\haris\.config\oh-my-posh\catppuccin-mocha.omp.json`.
- `oh-my-posh init pwsh --config <theme>` to validate the config loads.
## UI/UX notes
Catppuccin Mocha powerline with Nerd glyphs. See ./DESIGN.md.
