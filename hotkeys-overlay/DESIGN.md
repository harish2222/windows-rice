<!-- Author -: HKDEVS / Project -: Window-Rice / Title -: Hotkeys Overlay UI/UX Design Principles -->
# Hotkeys Overlay Design Principles
## 1. Visual language
- Omarchy-style translucent cheat-sheet popup.
- Borderless, always-on-top, layered Win32 window.
- Painted through `WM_PAINT` with `SetLayeredWindowAttributes`.
- No WebView, no Qt, no runtime dependencies, no external crates.
- All Win32 access is hand-rolled `extern "system"` declarations.
## 2. Geometry & materials
- Plain popup-class window, ignored by komorebi's window-management and float rules.
- Toggle semantics: first launch shows the window; a second launch finds it by class/title and closes it.
- No resident daemon: the same hotkey is both show and hide.
- Single source file `src/main.rs` (~645 lines) keeps the build instant and reproducible offline.
## 3. Typography
- Text drawn directly on the layered window from `src/main.rs`.
- Content lists focus/move hjkl, resize mode, fullscreen, terminal, browser, editor and komorebic passthroughs.
- Labels are kept in sync with GlazeWM's config bindings.
## 4. Interaction model
- Bound to `alt+slash` in GlazeWM, which shell-execs the exe.
- Dismiss with a second `Alt+/`, Esc, Enter, any letter or a click.
- Release profile: opt-level 3, thin LTO, strip symbols, panic=abort.
- Build with `cargo build --release` from the crate root.
## 5. Editing invariants
- Keep `[dependencies]` empty and the Win32 call chain intact.
- Preserve toggle-by-class/title behavior and the flat popup window class.
- Refresh the cheat-sheet text whenever GlazeWM bindings change.
