---
name: omnirush
description: How to read, edit and verify the Omnirush state directory; trigger when an agent touches its files.
license: MIT
---
# Omnirush State
## Purpose
Top-level state directory for Omnirush. It currently holds no flat config file; re-inventory before adding anything.
## Config file inventory
| File | Purpose |
| --- | --- |
| (empty) | No files found at inventory time. |
## Editing rules
- Use the Edit tool with exact strings; never Python scripts and never AutoHotkey.
- Re-check the directory before adding files; the app may have created content since inventory.
- Do not overwrite an existing config if one appears.
## Safety constraints
- Never git push unless explicitly asked; no out-of-scope deletes; no installs.
- Secrets, machine identifiers and credential files are untouched.
- Back up any file before overwriting it.
## Verification commands
- `Get-ChildItem -Force C:\Users\haris\.config\omnirush` to inspect current contents.
- `git -C C:\Users\haris\.config status --short -- omnirush` to inspect tracked changes.
## UI/UX notes
No user-facing UI; no dedicated DESIGN.md.
