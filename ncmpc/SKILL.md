---
name: ncmpc
description: How to read, edit and verify the ncmpc MPD client config; trigger when an agent touches its files.
license: MIT
---
# ncmpc MPD Client
## Purpose
Terminal MPD client styled as Apple Music accents over Catppuccin Mocha (xterm 111 light blue). Screens cycle with Tab; uses otty's palette for named colors.
## Config file inventory
| File | Purpose |
| --- | --- |
| config | Connection, interface, display and color sections (v0.20 syntax). |
## Editing rules
- Use the Edit tool with exact strings; never Python scripts and never AutoHotkey.
- Keep the Author/Project/Title header and the version note (`ncmpc.1 @ v0.20`).
- Preserve `screen-list = playlist browse artist search song outputs help`.
- Color values `111` and `240` are deliberate xterm-256 choices; do not convert to hex.
## Safety constraints
- Never git push unless explicitly asked; no out-of-scope deletes; no installs.
- Secrets, machine identifiers and credential files are untouched.
- Back up config before overwriting it.
## Verification commands
- `ncmpc --help` to confirm the build matches v0.20 options.
- Launch `ncmpc` and confirm it connects to the local MPD on 6600.
## UI/UX notes
Apple Music-style accents over Catppuccin Mocha. See ./DESIGN.md.
