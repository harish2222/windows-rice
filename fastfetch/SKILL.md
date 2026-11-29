---
name: fastfetch
description: How to read, edit and verify the Fastfetch system-info config; trigger when an agent touches its files.
license: MIT
---
<!-- Author -: HKDEVS / Project -: Window-Rice / Title -: Agent Guidance Skill -->
# Fastfetch System Information
## Purpose
JSONC config that renders a Sharingan ASCII logo in red/black, cyan keys, ` → ` separators and a fixed module list (title, OS, host, uptime, packages, shell, terminal, CPU, GPU, RAM, battery, colors).
## Config file inventory
| File | Purpose |
| --- | --- |
| config.jsonc | Logo, display and modules arrays. |
| sharingan.txt | ASCII art source referenced by `logo.source`. |
| winget_count.sh | Helper script. |
| logos/ | Alternative logo assets. |
## Editing rules
- Use the Edit tool with exact strings; never Python scripts and never AutoHotkey.
- Keep the Author/Project/Title header and the `$schema` URL.
- Preserve JSONC validity (comments and trailing commas are allowed).
- Keep the Sharingan logo path absolute (`C:/Users/haris/.config/fastfetch/sharingan.txt`).
## Safety constraints
- Never git push unless explicitly asked; no out-of-scope deletes; no installs.
- Secrets, machine identifiers and credential files are untouched.
- Back up config.jsonc before overwriting it.
## Verification commands
- `fastfetch --config C:\Users\haris\.config\fastfetch\config.jsonc`.
- Sourced from the pwsh profile's `fetch` function; run `pwsh -NoProfile -Command fetch`.
## UI/UX notes
Sharingan logo, cyan keys, arrow separators. See ./DESIGN.md.
