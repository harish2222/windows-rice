<!-- Author -: HKDEVS / Project -: Window-Rice / Title -: Installer UI/UX Design Principles -->
# Installer Design Principles
## 1. Visual language
- Rust TUI `rice-installer` v1.0.5 built on ratatui 0.29 and crossterm 0.28.
- Catppuccin-aligned styling consistent with the rest of the rice.
- serde / serde_json handle state; anyhow handles error propagation.
- Edition 2024 with `Cargo.lock` pinning the dependency graph.
## 2. Geometry & materials
- Terminal-fullscreen TUI panels with no GUI chrome.
- GUID-based unique temp directories prevent collisions and leave no residue.
- Downloaded assets are hash-pinned before use.
- Destructive operations are wrapped in `SupportsShouldProcess` guards.
## 3. Typography
- Monospace terminal text rendered by ratatui widgets.
- Glyphs follow the host terminal Nerd Font.
## 4. Interaction model
- Keyboard-driven TUI flow.
- The installer widens CurrentUser ExecutionPolicy to RemoteSigned.
- The previous policy value is recorded in `.config\.rice\execution-policy-previous.txt`.
- `tools/restore-exec-policy.ps1` can restore that recorded value.
- A hardened `install-hardened.ps1` replaced insecure `Invoke-Expression` bootstrapping.
## 5. Editing invariants
- Never reintroduce `Invoke-Expression` or `IWR | IEX` bootstrapping.
- Keep hash-pinned downloads, the ExecutionPolicy recording step and ShouldProcess guards.
- Do not touch secrets or machine identifiers.
