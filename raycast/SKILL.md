---
name: raycast
description: How to read, edit and verify the Raycast extensions directory; trigger when an agent touches its files.
license: MIT
---
# Raycast Extensions
## Purpose
Holds Raycast launcher extensions. The tracked content is small; `extensions/node_modules` contains installed dependencies and should not be hand-edited.
## Config file inventory
| File | Purpose |
| --- | --- |
| extensions/ | Installed Raycast extension sources. |
| extensions/node_modules/ | Installed npm dependencies (generated; do not edit). |
## Editing rules
- Use the Edit tool with exact strings; never Python scripts and never AutoHotkey.
- Prefer Raycast's own extension management CLI over hand-editing installed packages.
- Do not modify `node_modules`; changes belong in extension source, not installed output.
## Safety constraints
- Never git push unless explicitly asked; no out-of-scope deletes; no installs.
- Secrets, machine identifiers and credential files are untouched.
- Back up any source file before overwriting it.
## Verification commands
- `Get-ChildItem C:\Users\haris\.config\raycast\extensions` to list installed extensions.
- `raycast --version` to confirm the launcher is available.
## UI/UX notes
Launcher UI owned by Raycast; no dedicated DESIGN.md.
