<!-- Author -: HKDEVS / Project -: Window-Rice / Title -: Alacritty UI/UX Design Principles -->
# Alacritty Design Principles
## 1. Visual language
- Theme: Catppuccin Mocha, visually uniform with Otty, WezTerm and Windows Terminal.
- Background #1E1E2E, foreground #CDD6F4.
- Cursor and selection rosewater #F5E0DC, with dark #1E1E2E text.
- Normal palette: red #F38BA8, green #A6E3A1, yellow #F9E2AF, blue #89B4FA.
- Magenta #F5C2E7, cyan #94E2D5, black #45475A, white #BAC2DE.
- Bright palette lifts to #585B70 / #A6ADC8 for black/white endpoints.
- Transparent chrome: opacity 0.5, no window decorations.
## 2. Geometry & materials
- Startup mode Maximized; dynamic_padding true.
- Padding 8px x and y for an even frame.
- Scrolling history 50000 lines, multiplier 3 for heavy logs.
- Underline cursor, blinking Never, offset x=1 y=0.
- Material is flat translucent glass with no acrylic tint pulling wallpaper color.
## 3. Typography
- Agave Nerd Font Mono for normal, bold, italic and bold-italic styles.
- Size 15.0 for consistency with the other terminal emulators.
- Monospace metrics keep TUI grids and powerline glyphs aligned.
## 4. Interaction model
- Terminal shell is xonsh at the Python314 Scripts path, loading the full rice rc.
- Launched maximized; GlazeWM binds Win+Shift+Return for the terminal.
- Focus and movement are owned by GlazeWM alt+hjkl / alt+shift+hjkl.
- Large scrollback supports build and debug output.
## 5. Editing invariants
- Never change the shared Catppuccin hex values or the 0.5 opacity / no-decorations pair.
- Keep the Agave Nerd Font Mono 15 font stack and the xonsh shell path.
- Preserve the Author/Project/Title header comment.
