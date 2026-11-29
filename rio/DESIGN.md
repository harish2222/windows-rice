<!-- Author -: HKDEVS / Project -: Window-Rice / Title -: Rio UI/UX Design Principles -->
# Rio Design Principles
## 1. Visual language
- Catppuccin Mocha: background #1e1e2e, foreground #cdd6f4.
- Cursor #f5e0dc, selection #313244 with #cdd6f4 text.
- Normal palette uses magenta #cba6f7; dim and light variants provide muted steps.
- 0.6 opacity with acrylic blur and disabled decorations.
- Header also references CaskaydiaCove Nerd Font as the secondary family.
## 2. Geometry & materials
- Window padding_x and padding_y 8.0.
- Inner padding: top 4, bottom 0, left 8, right 8.
- Performance "High" with OpenGL renderer at 120fps.
- Blur on; `disable-unfocused-render = false`.
- Cursor is a blinking beam (800ms) with `unfocused-hollow = true`.
## 3. Typography
- Mononoki Nerd Font for regular, bold, italic and bold-italic styles.
- Font size 15.0, consistent with the other rice terminals.
## 4. Interaction model
- Tab navigation with the bar on top; `use-current-path = true`.
- Shell is xonsh at `C:\Users\haris\xonsh-env\Scripts\xonsh.exe`; editor is nvim.
- Scrollback history limit 100000 lines for heavy build logs.
- `confirm-before-quit = false`; OSC-52 clipboard enabled.
- PATH prepends cargo, scoop, xonsh, nu, Git and winget directories.
- Keybindings live in the `[keybindings] key = [...]` array.
## 5. Editing invariants
- Keep the opacity 0.6 / blur / decorations-disabled trio.
- Preserve the Catppuccin hex palette, Mononoki font stack and xonsh shell path.
- Do not drop the platform PATH entry or the 100k scrollback.
