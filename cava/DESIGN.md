<!-- Author -: HKDEVS / Project -: Window-Rice / Title -: Cava UI/UX Design Principles -->
# Cava Design Principles
## 1. Visual language
- Transparent background inherits the terminal rice; foreground #A6192E.
- Eight-stop gradient runs bottom (bass) to top (treble).
- Stops: #A6192E, #D84E4E, #E4935E, #D8A854, #92B060, #5CA89B, #62A3B5, #8AC9D2.
- Gradient values are rewritten by `yasb-theme set|next|prev` to follow the bar.
- Only `foreground` and `gradient_color_1`..`8` are theme-owned values.
## 2. Geometry & materials
- Bars fill terminal width (`bars = 0`), bar_width 2, bar_spacing 1.
- center_align 1, max_height 100; framerate 60, autosens 1, sensitivity 100.
- Output method `noncurses`, orientation bottom, stereo channels.
- xaxis none, show_idle_bar_heads 1 for a calm idle state.
- Lower cutoff 50 Hz, higher cutoff 12000 Hz; sleep_timer 0 (never sleeps).
## 3. Typography
- No text of its own: rendering is pure bar geometry inside the terminal.
- Glyph metrics come from the host terminal font, Agave / Mononoki Nerd Font Mono.
- No labels or axis text are drawn by cava itself.
## 4. Interaction model
- live-config = 1 reloads the visualizer automatically on save.
- Windows WASAPI loopback captures whatever is playing (MPD, cliamp, browsers).
- The `method` key in `[input]` must stay commented: this build rejects it.
- monstercat = 1 and waves = 1 give the classic riced look; noise_reduction 80.
## 5. Editing invariants
- Do not touch the general, output or smoothing blocks; only theme-owned colors.
- Never uncomment `[input] method` or the build rejects the config.
- Preserve the Author/Project/Title header and the gradient ownership comment.
