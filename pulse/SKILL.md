---
name: pulse
description: How to read, edit and verify the Pulse app state directory; trigger when an agent touches its files.
license: MIT
---
# Pulse App State
## Purpose
Holds a `cookie` auth artifact and the `HKDEVS-runtime` data directory. The cookie is SENSITIVE: never read or print its contents.
## Config file inventory
| File | Purpose |
| --- | --- |
| cookie | Authentication cookie (SENSITIVE - do not print or copy). |
| HKDEVS-runtime/ | Runtime data for the Pulse app. |
## Editing rules
- Use the Edit tool with exact strings; never Python scripts and never AutoHotkey.
- Never display, copy or summarize the `cookie` file.
- Prefer app-managed refresh over hand-editing auth state.
## Safety constraints
- Never git push unless explicitly asked; no out-of-scope deletes; no installs.
- The `cookie` is a secret and must remain untouched.
- Back up any file before an approved overwrite.
## Verification commands
- `Get-ChildItem -Force C:\Users\haris\.config\pulse` (names only, not secret contents).
- `git -C C:\Users\haris\.config check-ignore pulse/cookie` to confirm the cookie is ignored.
## UI/UX notes
No user-facing UI; no dedicated DESIGN.md.
