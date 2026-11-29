---
name: installer
description: How to read, edit and verify the Window-Rice TUI installer; trigger when an agent touches its files.
license: MIT
---
# Window-Rice TUI Installer
## Purpose
Rust TUI (`rice-installer` v1.0.5) that installs the Window-Rice desktop. Uses ratatui/crossterm and serde; owns the ExecutionPolicy-widening step that `tools/restore-exec-policy.ps1` can undo.
## Config file inventory
| File | Purpose |
| --- | --- |
| Cargo.toml | Package manifest: ratatui 0.29, crossterm 0.28, serde, serde_json, anyhow. |
| Cargo.lock | Pinned dependency graph. |
| src/ | Rust source for the installer TUI. |
| .cargo/ | Installer-local Cargo settings. |
## Editing rules
- Use the Edit tool with exact strings; never Python scripts and never AutoHotkey.
- Keep the `SupportsShouldProcess` guards and hash-pinned download logic intact.
- Do not reintroduce `Invoke-Expression` or unchecked `IWR | IEX` bootstrapping.
- Preserve the ExecutionPolicy recording step so the restore script keeps working.
## Safety constraints
- Never git push unless explicitly asked; no out-of-scope deletes; no installs.
- Secrets, machine identifiers and credential files are untouched.
- Back up any source file before overwriting it.
## Verification commands
- `cargo check --manifest-path C:\Users\haris\.config\installer\Cargo.toml`.
- `cargo build --release --manifest-path C:\Users\haris\.config\installer\Cargo.toml`.
## UI/UX notes
Terminal TUI with Catppuccin-aligned styling. See ./DESIGN.md for the design language.
