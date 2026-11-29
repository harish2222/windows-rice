<!-- Author -: HKDEVS / Project -: Window-Rice / Title -: Kew UI/UX Design Principles -->
# Kew Design Principles
## 1. Visual language
- "God Mode" frameless, focused aesthetic.
- `theme=catpuccin` (config spelling) with `colorMode=0`.
- Colors come from the Catppuccin Mocha theme, not album art.
- Glimmering text off (`hideGlimmeringText=1`) for a steady high-end look.
- Sixel cover art enabled (`coverEnabled=1`, `coverAnsi=0`, `coverStyle=sixels`).
- Discord RPC enabled for full social presence.
## 2. Geometry & materials
- Logo, help and footer all visible: hideLogo=0, hideHelp=0, hideFooter=0.
- Side cover shown; track time line visible with `simpleTimeStatus=1`.
- Collapse top-level folders off (`collapseTopLevel=0`).
- Progress bar is a continuous pill: `━` run chars, `┃` current char.
- Visualizer uses thin braille bars: visualizerHeight=6, visualizerBarWidth=1, braille on, color type 4.
- `replayGainCheckFirst=3` (auto) for consistent loudness.
## 3. Typography
- Terminal monospace rendering with animated song title (`titleDelay=1`).
- Long titles marquee; `trackTitleAsWindowTitle=1` mirrors the track into the window title.
## 4. Interaction model
- Ultimate binding set: Space/p playPause, Left/Right arrows and h/l prev/next, a seekBack.
- Full binding map lives in the `[key bindings]` block of kewrc.
- Mouse enabled (`mouseEnabled=1`).
- Crossfade always on: fadeQuick 3000ms, fadeMedium 5000ms, fadeSlow 10000ms.
- Chroma device "Headphones (Chu2 DSP)" drives lighting.
## 5. Editing invariants
- Keep `theme=catpuccin`, the frameless/focused flags and the Sixel cover config.
- Preserve the binding set and crossfade timings.
- Do not switch colorMode to album-derived colors without approval.
