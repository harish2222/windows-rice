---
name: xonsh
description: How to read, edit and verify the Xonsh shell configuration; trigger when an agent touches its files.
license: MIT
---
# Xonsh Shell Configuration
## Purpose
Unified Xonsh shell config: `~/.xonshrc` is the live rc; `rc.xsh`, `init.xsh` and `setup-xonsh.xsh` are stubs/companions kept for recoverability. Alacritty and Rio launch xonsh from here.
## Config file inventory
| File | Purpose |
| --- | --- |
| .xonshrc | Main unified rc (oh-my-posh init, aliases, modules, completer bridge). |
| rc.xsh, init.xsh | Stubs consolidated into `.xonshrc`; kept for backup/recovery. |
| setup-xonsh.xsh | Completer setup companion. |
| .xonshrc.bak.*, rc.xsh.bak.* | Timestamped backups - preserve them. |
| completer/, modules/ | Completer and custom module sources. |
## Editing rules
- Use the Edit tool with exact strings; never Python scripts and never AutoHotkey.
- Edit `.xonshrc` as the live config; do not re-add oh-my-posh subprocess init to `init.xsh`.
- Preserve the note that `init.xsh` is intentionally a stub.
- Keep existing backup files; do not prune them as part of an edit.
## Safety constraints
- Never git push unless explicitly asked; no out-of-scope deletes; no installs.
- Secrets, machine identifiers and credential files are untouched.
- Back up `.xonshrc` before overwriting it.
## Verification commands
- `xonsh -c "print('ok')"` to confirm the rc loads without error.
- `Get-Content C:\Users\haris\.config\xonsh\.xonshrc` to inspect the live config.
## UI/UX notes
Catppuccin-aligned prompt via oh-my-posh. See ./DESIGN.md.
