<!-- Author -: HKDEVS / Project -: Window-Rice / Title -: WezTerm UI/UX Design Principles -->
# WezTerm Design Principles
## 1. Visual language
- Catppuccin Mocha on Windows 11 Acrylic frosted glass.
- Background #1E1E2E, foreground #CDD6F4.
- Cursor and selection rosewater #F5E0DC with #1E1E2E foreground.
- Tab bar background #181825.
- Active tab: #1E1E2E bg / #CDD6F4 fg, bold.
- Inactive tab: #181825 bg / #A6ADC8 fg, normal weight.
- `window_background_opacity = 0.90` eliminates wallpaper tint.
## 2. Geometry & materials
- OpenGL front end, `max_fps = 144`, `animation_fps = 1`, `prefer_egl = true`.
- 8px uniform window padding.
- Decorations "NONE | RESIZE"; tab bar hidden when only one tab.
- Fancy tab bar off; initial grid 132x50 cells.
- Maximized at startup through the `gui-startup` hook.
## 3. Typography
- Agave Nerd Font Mono at size 15.0, cell_width 1.0.
- SteadyUnderline cursor with blink rate 0, matching Windows Terminal and Otty.
## 4. Interaction model
- Default program `nu.exe`; `term = "xterm-256color"`.
- Ctrl+Shift+Alt+h / v split panes right / down at 50%.
- Ctrl+Shift+U/I/O/P adjust pane size; Ctrl+9 PaneSelect; Ctrl+L debug overlay.
- Ctrl+Alt+O toggles opacity between 0.90 and 1.0.
## 5. Editing invariants
- Keep the Catppuccin scheme, Acrylic backdrop and 0.90 opacity.
- Preserve the explicit `config.colors` table and the maximize hook.
- Keep the full keybinding table; do not make the cursor blink.
