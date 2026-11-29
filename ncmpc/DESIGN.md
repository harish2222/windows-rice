<!-- Author -: HKDEVS / Project -: Window-Rice / Title -: ncmpc UI/UX Design Principles -->
# ncmpc Design Principles
## 1. Visual language
- Apple Music accents over Catppuccin Mocha.
- Named colors resolve through otty's palette; integers are fixed xterm-256 codes.
- Accent 111 (light blue) approximates #8ab4f8; 240 is the line color.
- 197 is the fixed red closest to Apple's #fa243c, offered as an alternate accent.
- `color background = none` keeps terminal transparency.
## 2. Geometry & materials
- Wide cursor on, hardware cursor off, `hide-cursor = 0`.
- Second column on, auto-center and wrap-around enabled.
- Marquee scrolling with `...` separator for long titles.
- Screens: playlist, browse, artist, search, song, outputs, help.
- Crossfade 5s and seek time 5s.
## 3. Typography
- List format `[[%artist% - ]%title%]|%shortfile%`.
- Status format appends the album in parentheses.
- `set-xterm-title = yes` with `[%artist% - ]%title%  -  ncmpc`.
- That title format keeps otty's tab showing the playing song.
- Display time (elapsed) and visible bitrate are on.
## 4. Interaction model
- Mouse enabled, timeout 10s reconnect tolerance.
- Audible bell off, visible bell on.
- Search mode 4 (artist+title), find-wrap and find-show-last on.
- `screen-list` order defines the Tab / Shift+Tab cycle.
## 5. Editing invariants
- Keep v0.20 option syntax and the screen-list order.
- Do not convert xterm color integers to hex; they are deliberate fixed codes.
- Preserve the xterm-title format that drives otty's tab title.
