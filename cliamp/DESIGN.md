<!-- Author -: HKDEVS / Project -: Window-Rice / Title -: CLIamp UI/UX Design Principles -->
# CLIamp Design Principles
## 1. Visual language
- Built-in `catppuccin` theme is the closest match to the shared Catppuccin Mocha palette.
- Custom `themes/apple-music.toml` is available via the `t` theme picker.
- Look-and-feel keys only: playback and provider settings stay at their defaults.
- The config cannot change how audio is chosen.
## 2. Geometry & materials
- Frame rhythm shared with kew: padding_horizontal 2, padding_vertical 1.
- Visualizer is 16 rows tall on an 80x24 terminal (`vis_rows = 16`).
- `visualizer = "Bars"`, volume-linked (`vis_volume_linked = true`).
- low_power off for full-quality rendering.
- Help bar visible (`hide_help_bar = false`), the cliamp equivalent of kew's footer.
- simplified = false keeps the full interface.
## 3. Typography
- Terminal-rendered; glyphs follow the host terminal font.
- Agave Nerd Font Mono is the rice standard for cliamp panes.
- Icons and bar characters use Nerd Font glyphs.
## 4. Interaction model
- `initial_directory = "~/Music/"` for the file browser.
- Audio: sample_rate 96000, buffer_ms 250, resample_quality 4, bit_depth 32.
- Config dir resolves HOME-first on this build: `~/.config/cliamp/config.toml` is read.
- `%APPDATA%\cliamp\config.toml` is NOT consulted on this machine.
- Playback history lives in `history.toml`; playlists in `playlists/`.
## 5. Editing invariants
- Do not add playback/provider keys to config.toml.
- Keep theme=catppuccin, vis_rows=16 and hide_help_bar=false.
- Preserve the HOME-first note and the Author/Project/Title header.
