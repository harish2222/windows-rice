---
name: .cargo
description: How to read, edit and verify the global Cargo build config; trigger when an agent touches its files.
license: MIT
---
# Global Cargo Configuration
## Purpose
Sets MSVC static CRT linking for every Rust build on this machine (`target-feature=+crt-static`), keeping release binaries self-contained.
## Config file inventory
| File | Purpose |
| --- | --- |
| config.toml | Global rustflags for the x86_64-pc-windows-msvc target. |
## Editing rules
- Use the Edit tool with exact strings; never Python scripts and never AutoHotkey.
- Keep the four-line Author/Project/Title header comment intact.
- Change `rustflags` only with user approval: static CRT affects every built crate.
- Preserve TOML table order and the existing target triple spelling.
## Safety constraints
- Never git push unless explicitly asked; no out-of-scope deletes; no installs.
- Secrets, machine identifiers and credential files are untouched.
- Back up config.toml before overwriting it.
## Verification commands
- `cargo check --manifest-path <crate>\Cargo.toml` to confirm flags apply cleanly.
- `cargo build --release --manifest-path <crate>\Cargo.toml` to confirm linking succeeds.
## UI/UX notes
No user-facing UI; no dedicated DESIGN.md.
