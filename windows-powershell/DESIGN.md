<!-- Author -: HKDEVS / Project -: Window-Rice / Title -: Windows PowerShell UI/UX Design Principles -->
# Windows PowerShell Design Principles
## 1. Visual language
- PS 5.1 profile using the `half-life` Oh-My-Posh theme.
- `$env:POSH_THEME` points at `half-life.omp.json` under `~/.config/oh-my-posh`.
- Cached init script regenerates only when the theme file is newer.
- Carapace selection color is set via `Set-PSReadLineOption -Colors`.
## 2. Geometry & materials
- Cached init scripts avoid spawning carapace and oh-my-posh on every startup.
- The yasb-theme-shell dot-source stays guarded behind `Test-Path`.
- That script was removed by design, so the guard prevents CommandNotFoundException.
## 3. Typography
- Monospace terminal text; prompt glyphs come from the half-life theme.
- Nerd Font glyphs are used for prompt icons.
## 4. Interaction model
- Carapace bridges: zsh, fish, bash, inshellisense.
- Tab is mapped to `MenuComplete` via `Set-PSReadlineKeyHandler`.
- Delayed actions: shutdown, reboot, lock, sleep and signout.
- Duration syntax accepts plain seconds or `20s`, `10m`, `2h`.
- Each action supports `cancel`: shutdown/reboot use `shutdown.exe /a`.
- Lock/sleep/signout cancel kills the hidden wait worker.
- `lockmyscreen` uses `rundll32.exe user32.dll,LockWorkStation`.
## 5. Editing invariants
- Keep the cached-init guards and the guarded yasb-theme-shell block.
- Preserve the delayed-action `cancel` semantics.
- Do not remove the `Test-Path` guards on shell spawn paths.
