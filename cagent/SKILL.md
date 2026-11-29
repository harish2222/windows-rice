---
name: cagent
description: How to read, edit and verify the cagent app state directory; trigger when an agent touches its files.
license: MIT
---
# Cagent App State
## Purpose
Stores first-run/tour markers and a user UUID written by the cagent tool. This is app-managed state, not hand-authored config.
## Config file inventory
| File | Purpose |
| --- | --- |
| .cagent_first_run | Marker for completed first-run setup. |
| .cagent_tour | Marker for completed guided tour. |
| user-uuid | Machine-local user identifier (treat as sensitive). |
## Editing rules
- Use the Edit tool with exact strings; never Python scripts and never AutoHotkey.
- Do not hand-edit marker files or `user-uuid`; the app owns their values.
- Preserve dotfile markers; their presence changes app behaviour.
## Safety constraints
- Never git push unless explicitly asked; no out-of-scope deletes; no installs.
- `user-uuid` is a machine identifier: never print or share its value.
- Back up any file before overwriting it.
## Verification commands
- `Get-ChildItem -Force C:\Users\haris\.config\cagent` to confirm markers exist.
- `git -C C:\Users\haris\.config status --short -- cagent` to inspect changes.
## UI/UX notes
No user-facing UI; no dedicated DESIGN.md.
