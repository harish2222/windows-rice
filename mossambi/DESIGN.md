<!-- Author -: HKDEVS / Project -: Window-Rice / Title -: Mossambi UI/UX Design Principles -->
# Mossambi Design Principles
## 1. Visual language
- Tokyo Night theme: `theme_mode: "tokyo_night"`, `appearance: "dark"`.
- Acrylic glass (`glass_effect: "acrylic"`) with `window_opacity: 0.94`.
- Citrus shade "classicblue"; icon pack "win11".
- `design_style: "zenith_pro"`, `look_preset: "windows_explorer"`.
- Explorer style "windows", sidebar style "finder", context menu style "finder".
## 2. Geometry & materials
- Details view with spacious row density and spacious corner style.
- `ui_scale: 1.0`, grid icon size 135.
- Zoom levels: explorer/list/grid 2, miller 3.
- Explorer columns [0,1,2,3,5] with explicit per-column widths.
- Dashboard slots: drives, quick_access, quick_actions, recent_files, activity.
- Sidebar favorites, pinned, locations and tools expanded by default.
## 3. Typography
- `font_family: null` uses the app default.
- TUI transparent background on (`tui_transparent_bg: true`).
- Animations: hover "spring" (stiffness 280, damping 0.95, mass 1.0).
- Selection "snappy", open "natural", peek "gentle", widget "bouncy".
- Window animation "Scale" over 0.28s; shimmer and micro-interactions on.
## 4. Interaction model
- Gesture wakeup (`gesture_type: "both"`, shake 25px, timeout 220ms).
- Hotkey wakeup enabled; wheel size 440; checkbox mode "hover".
- Launch at login, sound on, hidden files shown.
- Output mode "sibling"; shell context menu on.
## 5. Editing invariants
- Keep `prefs_version: 2` and the Tokyo Night / acrylic / opacity trio.
- Do not change `conv_*` presets: lossless images, 320k audio, CRF 16 video.
- Preserve the full animations object and its spring constants.
