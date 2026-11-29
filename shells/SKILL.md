---
name: shells
description: How to read, edit and verify the cross-shell configuration tree; trigger when an agent touches its files.
license: MIT
---
<!-- Author -: HKDEVS / Project -: Window-Rice / Title -: Agent Guidance Skill -->
# Cross-Shell Configuration Tree
## Purpose
Collects per-shell config families (nushell, powershell, xonsh). Nushell carries the richest setup: carapace, omp, completer, plugin manager and history.
## Config file inventory
| File | Purpose |
| --- | --- |
| nushell/config.nu, env.nu, enhanced-config.nu | Nushell config and environment (RIPGREP_CONFIG_PATH, PATH). |
| nushell/carapace.nu, omp.nu, plugin-manager.nu, startup-check.nu | Completion, prompt, plugins and startup validation. |
| nushell/completer/, completions/, modules/, vendor/ | Completion/completer sources. |
| nushell/history.sqlite3* | Shell history database (SENSITIVE - do not print). |
| powershell/, xonsh/ | Per-shell config mirrors/companions. |
## Editing rules
- Use the Edit tool with exact strings; never Python scripts and never AutoHotkey.
- Preserve `.bak-*` files in `nushell/`; they are deliberate recovery points.
- Do not print or export the SQLite history contents.
- Keep `RIPGREP_CONFIG_PATH` and PATH edits in `env.nu`, not `config.nu`.
## Safety constraints
- Never git push unless explicitly asked; no out-of-scope deletes; no installs.
- Secrets, tokens, history and machine identifiers are untouched.
- Back up any shell config before overwriting it.
## Verification commands
- `nu -c "source C:/Users/haris/.config/shells/nushell/config.nu"` to validate Nushell config.
- `pwsh -NoProfile -Command "$PROFILE"` to confirm PowerShell profile path.
## UI/UX notes
Shell prompt aesthetic follows Catppuccin Mocha. See ./DESIGN.md.
