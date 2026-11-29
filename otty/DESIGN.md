<!-- Author -: HKDEVS / Project -: Window-Rice / Title -: Otty UI/UX Design Principles -->
# Otty Design Principles
## 1. Visual language
- "Clear" theme: every surface is neutral black at 0.5 opacity.
- `material = "none"` lives in theme files, so no acrylic/mica tint pulls wallpaper color.
- `auto-theme-dark-mode = false` pins the light slot; no custom theme file.
- foreground #f2f2f2, background #000000, selection #ffffff50.
- cursor-color #f2f2f2.
## 2. Geometry & materials
- Uniform 0.5 opacity for window, unfocused split and cursor.
- window-size "remember", `window_layout = "tabs-bottom"`.
- scrollback-lines 50000, max-fps 120, freeze-inactive-tab true.
- session-log-size-mb 10.
## 3. Typography
- Agave Nerd Font Mono for normal, bold, italic and bold-italic.
- font-size 15, ligatures "calt", natural Windows text rendering.
- Underline cursor with blink `always_off`.
## 4. Interaction model
- Default shell `command = "nu"`, `working-directory = "inherit"`.
- Default profile is the first UUID profile.
- Nine UUID profiles plus `hkdevs-pwsh7` and `hkdevs-xonsh`.
- Keybinds: `ctrl+w=close_tab`, `ctrl+r=rename_tab`.
- Clean window each launch (`on-launch = "new_window"`, no process restore).
- Quit after last window; copy-on-select and clipboard-paste protection on.
## 5. Editing invariants
- Only flat documented keys are valid: `gpu_acceleration`, `material`, `blur`, `line-height` are NOT config keys.
- Do not set a custom theme or enable auto dark-mode switching.
- Preserve the profile list and the 0.5 opacity trio.
