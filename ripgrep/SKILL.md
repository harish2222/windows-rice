---
name: ripgrep
description: How to read, edit and verify the global ripgrep config; trigger when an agent touches its files.
license: MIT
---
# Global Ripgrep Configuration
## Purpose
Single global option file referenced by `RIPGREP_CONFIG_PATH` (set in nushell `env.nu`). Currently enables smart-case searching for every `rg` invocation.
## Config file inventory
| File | Purpose |
| --- | --- |
| config | One option per line; `smart-case` is active. |
## Editing rules
- Use the Edit tool with exact strings; never Python scripts and never AutoHotkey.
- Keep the Author/Project/Title header and the `RIPGREP_CONFIG_PATH` documentation comment.
- Add one CLI flag per line (without leading `--`); keep the file newline-terminated.
- Do not add flags that change search results broadly without user approval.
## Safety constraints
- Never git push unless explicitly asked; no out-of-scope deletes; no installs.
- Secrets, machine identifiers and credential files are untouched.
- Back up config before overwriting it.
## Verification commands
- `$env:RIPGREP_CONFIG_PATH='C:\Users\haris\.config\ripgrep\config'; rg --version`.
- `rg --files C:\Users\haris\.config` to confirm the config parses and smart-case applies.
## UI/UX notes
CLI tool; no dedicated DESIGN.md.
