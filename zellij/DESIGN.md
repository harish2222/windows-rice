<!-- Author -: HKDEVS / Project -: Window-Rice / Title -: Zellij UI/UX Design Principles -->
# Zellij Design Principles
## 1. Visual language
- Catppuccin Mocha theme with `theme_light "catppuccin-latte"` auto-swap.
- `rounded_corners = true`, `pane_frames = true`, `styled_underlines = true`.
- Visual bell, OSC-8 hyperlinks, mouse mode and hover effects enabled.
- `show_startup_tips` and `show_release_notes` on.
## 2. Geometry & materials
- Panes with frames; `default_layout "default"`.
- Compact layout is available but intentionally commented out.
- `auto_layout = true`, `session_serialization = true`.
- Serialization interval 60s with pane viewport serialization.
- `on_force_close "quit"` provides cleanup safety.
## 3. Typography
- Terminal monospace rendering.
- Tab bar and pane frames use the theme's styled underlines and rounded corners.
## 4. Interaction model
- `keybinds clear-defaults=true`: all bindings are explicit.
- Default shell `C:/Program Files/PowerShell/7/pwsh.exe`, cwd `C:/Users/haris`.
- Pane mode: hjkl/arrows MoveFocus, `n` new pane, `d` down, `r` right.
- Pane mode also: `f` fullscreen, `w` floating, `e` embed, `z` toggle frames.
- Tab mode: hjkl prev/next, `1`-`9` go to tab, `n` new, `x` close.
- Resize mode: hjkl/arrows and `+`/`-` for size changes.
- Shared: `Ctrl g` locked, `Ctrl t` normal, `Alt [`/`]` swap layouts, `Alt f` floating.
## 5. Editing invariants
- Keep `clear-defaults=true` and the full explicit mode map.
- Preserve the Catppuccin Mocha/Latte theme pair and the pwsh7 shell.
- Do not remove the pane/tab hjkl bindings.
