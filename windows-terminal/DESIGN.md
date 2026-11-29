<!-- Author -: HKDEVS / Project -: Window-Rice / Title -: Windows Terminal UI/UX Design Principles -->
# Windows Terminal Design Principles
## 1. Visual language
- Catppuccin Mocha is the default color scheme for all profiles.
- `intenseTextStyle: "all"`, `antialiasingMode: "cleartype"` (grayscale for music profiles).
- Default profile GUID `{574e775e-4f2a-5b96-ac1e-a2962a402336}`.
- launchMode `maximizedFocus` for a full-screen start.
## 2. Geometry & materials
- 88% opacity with `useAcrylic: true`.
- 8px padding, scrollbar visible, cursor `doubleUnderscore`.
- Initial grid 132x50 cells.
- Hidden KewMusic and CLIampMusic profiles share the font and opacity.
- Music profiles use grayscale antialiasing and tabColor #45475A.
## 3. Typography
- Agave Nerd Font Mono at size 15 across defaults and music profiles.
- Copy-on-select with `copyFormatting: "none"`.
## 4. Interaction model
- Ctrl+C copy, Ctrl+V paste, Alt+Shift+D duplicate pane auto.
- `newTabMenu` uses `remainingProfiles`.
- Profiles include Windows PowerShell and Command Prompt.
- Hidden Kew and CLIamp music profiles start in `C:\Users\haris\Music`.
## 5. Editing invariants
- Never change profile GUIDs: `defaultProfile` and external launchers reference them.
- Keep Catppuccin Mocha, opacity 88, acrylic, padding 8 and the doubleUnderscore cursor.
- Preserve JSONC validity and the `$schema` header.
