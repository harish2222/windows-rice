---
name: completer
description: How to read, edit and verify the Completer shell-completion setup scripts; trigger when an agent touches its files.
license: MIT
---
# Completer Shell Setup
## Purpose
Per-shell setup scripts that wire lazy carapace TAB completion and the Completer argument-completion library (from `Z:\Projects\Completer`) into each shell profile.
## Config file inventory
| File | Purpose |
| --- | --- |
| setup-pwsh.ps1 | PowerShell 7/5.1: lazy carapace TAB, completer library, self-completion. |
| setup-nu.nu | Nushell setup companion. |
| setup-xonsh.xsh | Xonsh setup companion. |
| completions/ | Generated completion definitions. |
## Editing rules
- Use the Edit tool with exact strings; never Python scripts and never AutoHotkey.
- `setup-pwsh.ps1` is sourced by ONE guarded line in each PowerShell profile: keep that contract.
- Preserve the lazy-load design: do not move carapace init onto the critical startup path.
- Keep the `$script:CompleterLib = 'Z:\Projects\Completer\completer.ps1'` path unless asked.
## Safety constraints
- Never git push unless explicitly asked; no out-of-scope deletes; no installs.
- Secrets, machine identifiers and credential files are untouched.
- Back up any setup script before overwriting it.
## Verification commands
- `pwsh -NoProfile -Command ". C:\Users\haris\.config\completer\setup-pwsh.ps1"` to load without error.
- `pwsh -NoProfile -Command "Get-Command completer"` to confirm registration.
## UI/UX notes
Terminal completion UI only; no dedicated DESIGN.md.
