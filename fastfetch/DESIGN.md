<!-- Author -: HKDEVS / Project -: Window-Rice / Title -: Fastfetch UI/UX Design Principles -->
# Fastfetch Design Principles
## 1. Visual language
- Sharingan ASCII logo from `sharingan.txt`, colored red (1) on black (2).
- Keys are cyan via `display.color.keys`; separator is ` → `.
- Cursor hidden (`hideCursor: true`) for a clean still-frame render.
- Final `colors` module prints the terminal palette swatches.
- Custom Host module hardcodes "HKDEVS" as the machine label.
## 2. Geometry & materials
- Logo padding: top 0, left 1, right 2.
- Flat terminal text layout, no GUI surfaces.
- A `break` separates system modules from the trailing color swatches.
- Logo path is absolute: `C:/Users/haris/.config/fastfetch/sharingan.txt`.
## 3. Typography
- Monospaced terminal rendering; ASCII art and key/value rows align.
- Host font is Agave / Mononoki Nerd Font Mono in the rice terminals.
- Key color is cyan; values inherit terminal foreground.
## 4. Interaction model
- Module order: title, separator, OS, Host, uptime, packages, shell, terminal, CPU, GPU, RAM, battery, break, colors.
- Packages format: `{choco} (choco), {scoop-user} (scoop)`.
- Invoked on demand from the PowerShell profile `fetch` function.
- Aliases `ffetch` and `neofetch` point to the same config path.
## 5. Editing invariants
- Keep the absolute logo source path and the `$schema` URL.
- Preserve JSONC validity and the module list order.
- Do not rename the config: the profile alias references it by exact path.
