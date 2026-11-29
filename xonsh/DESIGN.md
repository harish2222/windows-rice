<!-- Author -: HKDEVS / Project -: Window-Rice / Title -: Xonsh UI/UX Design Principles -->
# Xonsh Design Principles
## 1. Visual language
- Unified Xonsh rc (`.xonshrc`) with an Oh-My-Posh Catppuccin prompt.
- Alacritty and Rio launch xonsh from this config, carrying the shared rice prompt language.
- No subprocess oh-my-posh init: the main rc owns prompt initialization.
- Cached init scripts replace a per-start subprocess that previously slowed startup.
## 2. Geometry & materials
- `init.xsh` and `rc.xsh` are intentionally stubs consolidated into `.xonshrc`.
- The stubs are kept only for recoverability from `.bak-*` files.
- `setup-xonsh.xsh` wires the Completer library.
- `completer/` and `modules/` hold custom completion and module code.
## 3. Typography
- Monospace terminal rendering.
- Prompt glyphs come from the Oh-My-Posh Catppuccin theme and Nerd Fonts.
## 4. Interaction model
- Aliases and modules are registered once in the main rc.
- Duplicate registration was a prior bug and must not return.
- Completion is bridged through carapace and the Completer library.
- Backup files (`.xonshrc.bak.*`, `rc.xsh.bak.*`) are deliberate recovery points.
## 5. Editing invariants
- Edit `.xonshrc` as the live config.
- Never re-add the oh-my-posh subprocess init to `init.xsh`.
- Keep the stub note, backup files and the `setup-xonsh.xsh` completer bridge.
