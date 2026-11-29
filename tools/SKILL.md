---
name: tools
description: How to read, edit and verify the Window-Rice helper scripts; trigger when an agent touches its files.
license: MIT
---
# Window-Rice Helper Tools
## Purpose
Standalone maintenance scripts, notably the ExecutionPolicy restoration companion to the installer's security cycle.
## Config file inventory
| File | Purpose |
| --- | --- |
| restore-exec-policy.ps1 | Restores the CurrentUser ExecutionPolicy recorded before install widened it. |
| term-launch/ | Terminal launcher helpers. |
## Editing rules
- Use the Edit tool with exact strings; never Python scripts and never AutoHotkey.
- Keep `SupportsShouldProcess`-style guards and `-Show` dry-run behaviour in restore-exec-policy.ps1.
- Preserve the state path `.config\.rice\execution-policy-previous.txt`; do not hardcode a policy value.
## Safety constraints
- Never git push unless explicitly asked; no out-of-scope deletes; no installs.
- Secrets, machine identifiers and credential files are untouched.
- Back up any script before overwriting it.
## Verification commands
- `pwsh -NoProfile -ExecutionPolicy Bypass -File .\tools\restore-exec-policy.ps1 -Show`.
- Full restore: `pwsh -NoProfile -ExecutionPolicy Bypass -File .\tools\restore-exec-policy.ps1`.
## UI/UX notes
CLI utility only; no dedicated DESIGN.md.
