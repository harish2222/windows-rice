---
name: containers
description: How to read, edit and verify container engine config state; trigger when an agent touches its files.
license: MIT
---
# Container Engine State
## Purpose
Holds Podman engine configuration/state. Keep this separate from `docker/`, which owns the Windows-container test harness.
## Config file inventory
| File | Purpose |
| --- | --- |
| podman/ | Podman engine configuration and runtime state. |
## Editing rules
- Use the Edit tool with exact strings; never Python scripts and never AutoHotkey.
- Prefer `podman` CLI commands over hand-editing engine state files.
- Remember podman-on-Windows runs Linux containers only; it cannot serve the Window-Rice test suites.
## Safety constraints
- Never git push unless explicitly asked; no out-of-scope deletes; no installs.
- Secrets, machine identifiers and credential files are untouched.
- Back up any file before overwriting it.
## Verification commands
- `Get-ChildItem -Force C:\Users\haris\.config\containers` to confirm layout.
- `podman info --format "{{.Host.OS}}"` to verify engine state.
## UI/UX notes
No user-facing UI; no dedicated DESIGN.md.
