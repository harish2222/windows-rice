<!-- Author -: HKDEVS / Project -: Window-Rice / Title -: Komorebi UI/UX Design Principles -->
# Komorebi Design Principles
## 1. Visual language
- All visual material belongs to komorebi: borders, gaps, window hiding and layout indicators.
- GlazeWM visuals stay deliberately neutral so the two never compete.
- YASB draws the bar with native komorebi widgets, completing the single-owner design.
- `applications.json` assigns per-app behavior through Exe/Class/Title matchers.
- Actions include `ignore`, `manage` and `tray_and_multi_window`.
- Examples: Photoshop dialogs ignored; Affinity apps managed by exact title.
- `matching_strategy` values (Equals, Legacy, DoesNotContain) are case-sensitive.
## 2. Geometry & materials
- Tiling layouts, workspaces and stacks define all window geometry.
- Stacks act as tab-like containers, cycled from GlazeWM bindings.
- Per-app rules prevent dialogs and tray windows from being tiled.
## 3. Typography
- No text rendering of its own.
- Workspace and layout labels appear in the YASB bar, not in komorebi.
## 4. Interaction model
- Startup script v2 starts komorebi only if no process is running.
- It waits up to 30s for `komorebic state` to respond, then launches YASB if absent.
- With apps enabled it places Windows Terminal on workspace 0.
- Zen Browser goes maximized on workspace 1, then focus returns to workspace 0.
- The `-NoApps` switch skips app placement for a config-only start.
## 5. Editing invariants
- Preserve the ownership boundary: komorebi tiles, GlazeWM binds keys, YASB draws the bar.
- Keep the readiness loop and the `-NoApps` switch in komorebi-startup.ps1.
- Keep all backup files and validate applications.json after edits.
