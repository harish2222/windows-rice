---
name: cava
description: How to read, edit and verify the Cava audio visualizer config; trigger when an agent touches its files.
license: MIT
---
<!-- Author -: HKDEVS / Project -: Window-Rice / Title -: Agent Guidance Skill -->
# Cava Audio Spectrum Visualizer
## Purpose
WASAPI-loopback spectrum visualizer with monstercat waves, a bottom-to-top 8-stop gradient rewritten by `yasb-theme`, and `live-config = 1` auto-reload.
## Config file inventory
| File | Purpose |
| --- | --- |
| config | General, input, output (`method = noncurses`), color gradient and smoothing blocks. |
| shaders/ | Optional shader assets. |
| themes/solarized_dark, themes/tricolor | Alternate theme presets. |
## Editing rules
- Use the Edit tool with exact strings; never Python scripts and never AutoHotkey.
- Keep the Author/Project/Title header and the gradient ownership comment.
- Do NOT uncomment `method` in `[input]`: this build rejects it; loopback is automatic on Windows.
- Only edit `gradient_color_1`..`8` and `foreground`; other blocks are hand-tuned.
## Safety constraints
- Never git push unless explicitly asked; no out-of-scope deletes; no installs.
- Secrets, machine identifiers and credential files are untouched.
- Back up config before overwriting it.
## Verification commands
- `cava -p C:\Users\haris\.config\cava\config` to run the visualizer.
- `cava -p C:\Users\haris\.config\cava\config -d` for a dry config parse.
## UI/UX notes
Transparent background inherits terminal rice; 8-stop gradient. See ./DESIGN.md.
