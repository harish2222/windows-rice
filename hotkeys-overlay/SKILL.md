---
name: hotkeys-overlay
description: How to read, edit and verify the hotkeys overlay app; trigger when an agent touches its files.
license: MIT
---
# Hotkeys Overlay
## Purpose
Omarchy-style `Alt+/` cheat-sheet overlay: a borderless, always-on-top layered Win32 window. Zero external crates, single-file Rust (`src/main.rs` ~645 lines), toggle semantics (second launch closes it).
## Config file inventory
| File | Purpose |
| --- | --- |
| Cargo.toml | Package `hotkeys-overlay` 0.1.0, edition 2024, empty dependencies, release profile. |
| Cargo.lock | Pinned lockfile. |
| hotkeys-overlay.md | Design/build documentation. |
| src/main.rs | All Win32 `extern "system"` declarations and drawing logic. |
| target/ | Build output (generated). |
## Editing rules
- Use the Edit tool with exact strings; never Python scripts and never AutoHotkey.
- Keep `[dependencies]` empty: no crates, no WebView, no Qt, no runtime deps.
- Preserve the `RegisterClass`/`CreateWindowEx`/`WM_PAINT`/`SetLayeredWindowAttributes` chain.
- Keep the class/title lookup that makes a second launch close the existing window.
- Refresh the cheat-sheet text from GlazeWM's config when bindings change.
## Safety constraints
- Never git push unless explicitly asked; no out-of-scope deletes; no installs.
- Secrets, machine identifiers and credential files are untouched.
- Back up source files before overwriting them.
## Verification commands
- `cargo build --release --manifest-path C:\Users\haris\.config\hotkeys-overlay\Cargo.toml`.
- Press `Alt+/` twice: window shows then hides; Esc/Enter/letter/click also dismisses.
## UI/UX notes
Translucent cheat-sheet popup. See ./DESIGN.md.
