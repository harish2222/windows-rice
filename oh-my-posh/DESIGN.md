<!-- Author -: HKDEVS / Project -: Window-Rice / Title -: Oh-My-Posh UI/UX Design Principles -->
# Oh-My-Posh Design Principles
## 1. Visual language
- Catppuccin Mocha v3 theme plus the half-life theme for PowerShell 5.1.
- Left session segment in mauve #cba6f7, plain style.
- Path powerline block: blue #89b4fa background, #1e1e2e foreground.
- Git powerline block: green #a6e3a1 background, #1e1e2e foreground.
- Status segment in red #f38ba8, shown only on non-zero exit.
- Right prompt: execution time #6c7086, clock teal #94e2d5.
## 2. Geometry & materials
- Powerline separator glyph `\ue0b0`.
- Git icons: branch `\uf126`, staging `\uf046`, working `\uf044`.
- `final_space: true` pads the end of the prompt.
- Path uses folder style with `/` as separator.
- Git fetches status and upstream icon.
## 3. Typography
- Nerd Font glyphs rendered by the host terminal.
- Agave Nerd Font Mono is the rice standard.
- Time format `15:04:05`; execution time shows after a 500ms threshold.
## 4. Interaction model
- pwsh7 initializes the Catppuccin theme through a cached init script.
- windows-powershell sets `$env:POSH_THEME` to `half-life.omp.json`.
- Cached init scripts regenerate when the theme file is newer.
- No prompt logic is hand-edited in the cache files.
## 5. Editing invariants
- Keep `version: 3` and the `$schema` URL.
- Preserve the powerline glyphs and Catppuccin hex palette.
- Do not edit cached init files directly; change the theme source instead.
