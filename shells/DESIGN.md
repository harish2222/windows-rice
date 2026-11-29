<!-- Author -: HKDEVS / Project -: Window-Rice / Title -: Shells UI/UX Design Principles -->
# Shells Design Principles
## 1. Visual language
- Catppuccin-aligned prompt aesthetic across all shell families.
- Nushell uses `omp.nu` for Oh-My-Posh integration.
- `carapace.nu` provides completion integration for the same shell.
- PowerShell and Xonsh companions mirror the shared prompt/color language.
## 2. Geometry & materials
- Nushell splits concerns: `config.nu` holds config, `env.nu` holds environment.
- `RIPGREP_CONFIG_PATH` and PATH edits belong in `env.nu`.
- `enhanced-config.nu` holds extended config.
- `plugin-manager.nu` manages plugins; `startup-check.nu` validates startup.
- History is a SQLite DB (`history.sqlite3*`); keep it out of reports and exports.
- Backup files (`.bak-*`) are deliberate recovery points from prior edits.
## 3. Typography
- Monospace terminal rendering throughout.
- Nerd Font glyphs come from the Oh-My-Posh Catppuccin theme.
## 4. Interaction model
- Carapace bridges cover zsh, fish, bash and inshellisense.
- The Completer library and generated completions live in `completer/` and `completions/`.
- Custom modules live in `modules/`; vendored code in `vendor/`.
- PowerShell and Xonsh directories hold per-shell mirrors and companions.
## 5. Editing invariants
- Keep `RIPGREP_CONFIG_PATH` and PATH edits in `env.nu`, not `config.nu`.
- Preserve backup files and never print SQLite history.
- Do not move completion setup onto the critical startup path.
