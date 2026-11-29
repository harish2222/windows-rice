---
name: carapace
description: How to read, edit and verify multi-shell completion config; trigger when an agent touches its files.
license: MIT
---
<!-- Author -: HKDEVS / Project -: Window-Rice / Title -: Agent Guidance Skill -->
# Carapace Completion Configuration
## Purpose
Provides shell-agnostic argument completion via the `fish`-style bracketed listing with descriptions, wired into pwsh, nushell, xonsh and bash bridges.
## Config file inventory
| File | Purpose |
| --- | --- |
| config.yaml | Shared style setting (`style: fish`) plus Author/Project/Title header. |
| bin/ | Local helper binaries. |
| overlays/ | Per-shell completion overlays. |
| specs/ | Completion spec definitions. |
## Editing rules
- Use the Edit tool with exact strings; never Python scripts and never AutoHotkey.
- Keep `style: fish` unless the user requests another completion style.
- Preserve the header comment block; do not reorder the flat YAML key.
- Edits to `specs/` and `overlays/` require checking the owning shell's profile.
## Safety constraints
- Never git push unless explicitly asked; no out-of-scope deletes; no installs.
- Secrets, machine identifiers and credential files are untouched.
- Back up config.yaml before overwriting it.
## Verification commands
- `carapace --list` to confirm the config parses and specs load.
- `pwsh -NoProfile -Command "carapace _carapace | Out-Null"` to validate PowerShell init.
## UI/UX notes
Terminal completion UI only; no dedicated DESIGN.md.
