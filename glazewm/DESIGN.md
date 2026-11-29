<!-- Author -: HKDEVS / Project -: Window-Rice / Title -: GlazeWM UI/UX Design Principles -->
# GlazeWM Design Principles
## 1. Visual language
- Neutral by policy: all inner and outer gaps are 0px.
- Window colors and effects are neutral because komorebi owns geometry, borders and transparency.
- `hide_method: "cloak"` keeps ignored windows visible in the taskbar.
- `focus_follows_cursor: false` and `cursor_jump.enabled: false`.
- `toggle_workspace_on_refocus: false` prevents focus fights with komorebi.
## 2. Geometry & materials
- Window effects enabled for focused and other windows: border, corner style, transparency.
- `hide_title_bar` is enabled only for the focused window.
- The catch-all `window_rules` with `match: [{}]` and `commands: ["ignore"]` keeps GlazeWM from tiling.
- `on: ["manage"]` and `run_once: true` apply the ignore rule once per window.
- Workspaces "1" through "9" exist only because GlazeWM requires one; they stay inactive.
## 3. Typography
- No text rendering: GlazeWM is a pure hotkey daemon in this rice.
## 4. Interaction model
- alt+hjkl / arrows focus; alt+shift+hjkl / arrows move windows.
- alt+1-9 switch workspaces; alt+s / alt+shift+s stack and unstack.
- alt+oem_tilde cycles focus; alt+u / alt+ctrl+u cycle stacks.
- alt+r enters resize mode: hjkl resize edges, Shift+hjkl resize axes.
- Resize mode uses oem_plus / oem_minus for container padding; Esc, Enter or alt+r exit.
- Key names use `oem_comma` / `oem_period`, NOT `comma` / `period`.
- Every binding runs `silent-run komorebic ...` so no console flashes.
## 5. Editing invariants
- Never remove the catch-all ignore rule or give GlazeWM tiling duties.
- Preserve the startup/shutdown/config-reload komorebi lifecycle commands.
- Keep the resize-mode binding map and all `.bak-*` backups.
