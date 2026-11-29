---
name: windows-powershell
description: How to read, edit and verify the Windows PowerShell 5.1 profile; trigger when an agent touches its files.
license: MIT
---
# Windows PowerShell 5.1 Profile
## Purpose
PS 5.1 profile: cached carapace completion, half-life oh-my-posh prompt, guarded yasb-theme-shell dot-source and delayed system actions (shutdown/reboot/lock/sleep/signout with `cancel`).
## Config file inventory
| File | Purpose |
| --- | --- |
| Microsoft.PowerShell_profile.ps1 | Single profile file with all helpers and cached init logic. |
## Editing rules
- Use the Edit tool with exact strings; never Python scripts and never AutoHotkey.
- Keep the `$env:CARAPACE_BRIDGES` value and the cached-init guards (rebuild only when exe/theme is newer).
- Preserve the guarded yasb-theme-shell dot-source: the script no longer exists by design.
- Keep the delayed-action `cancel` semantics and hidden wait-worker approach.
## Safety constraints
- Never git push unless explicitly asked; no out-of-scope deletes; no installs.
- Secrets, machine identifiers and credential files are untouched.
- Back up the profile before overwriting it.
## Verification commands
- `powershell.exe -NoProfile -Command ". C:\Users\haris\.config\windows-powershell\Microsoft.PowerShell_profile.ps1"`.
- `powershell.exe -NoProfile -Command "Get-Command lockmyscreen"` to confirm helpers load.
## UI/UX notes
Half-life prompt theme. See ./DESIGN.md.
