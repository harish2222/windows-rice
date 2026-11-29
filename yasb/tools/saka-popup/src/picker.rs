// ============================================================================
// Author -: HKDEVS
// Project -: Window-Rice
// Title -: Saka Popup Android-style Calendar & Clock Picker Geometry
// ============================================================================
//! Pure geometry and state for the modal date/time pickers.
//!
//! The pickers follow Android's Material interaction model — a month grid and
//! an analogue clock dial — but are painted with the panel's Apple HIG
//! materials (squircle card, 1px hairline, one sparse accent). All geometry is
//! a pure function of the card rect so painting and hit-testing cannot drift.
//! No GDI, no window handles: that is what makes it unit-testable.

use saka::days_in_month;

/// Size of the modal card in logical pixels. Fits every layout mode.
pub const CARD_W: i32 = 420;
pub const CARD_H: i32 = 470;

/// Height of the stepper header row and the footer action row.
pub const HEADER_H: i32 = 40;
pub const FOOTER_H: i32 = 44;
/// Calendar cell box.
pub const CELL: i32 = 44;
pub const GRID_COLS: i32 = 7;
pub const GRID_ROWS: i32 = 6;

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum ClockPhase {
    Hour,
    Minute,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Picker {
    Closed,
    Calendar { year: i32, month: u32, selected: u32 },
    Clock { hour: u32, minute: u32, phase: ClockPhase },
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum CalendarAction {
    Prev,
    Next,
    Day(u32),
    Cancel,
    Ok,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum ClockAction {
    HourField,
    MinuteField,
    Dial(u32),
    Cancel,
    Ok,
}

impl Default for Picker {
    fn default() -> Self {
        Self::Closed
    }
}

impl Picker {
    pub fn is_open(self) -> bool {
        !matches!(self, Self::Closed)
    }
}

/// Centre the card in the window, clamped so a small layout never clips it.
pub fn card_rect(w: i32, h: i32) -> (i32, i32, i32, i32) {
    let cw = CARD_W.min(w - 16).max(120);
    let ch = CARD_H.min(h - 16).max(120);
    let x = (w - cw) / 2;
    let y = (h - ch) / 2;
    (x, y, x + cw, y + ch)
}

/// `(x, y, w, h)` of the previous / next month step buttons and the title.
pub fn calendar_header(card: (i32, i32, i32, i32)) -> [(i32, i32, i32, i32); 3] {
    let (x0, y0, x1, _) = card;
    let mid = (x0 + x1) / 2;
    [
        (x0 + 24, y0 + 18, 34, HEADER_H),
        (mid - 100, y0 + 18, 200, HEADER_H),
        (x1 - 58, y0 + 18, 34, HEADER_H),
    ]
}

/// Top-left of the 7-day weekday strip.
pub const fn weekday_y(card_y: i32) -> i32 {
    card_y + 72
}

/// `(day, x, y, w, h)` for the 42 grid cells; day 0 is a leading blank.
pub fn calendar_cells(card: (i32, i32, i32, i32), year: i32, month: u32) -> [(u32, i32, i32, i32, i32); 42] {
    let (x0, y0, x1, _) = card;
    let grid_w = x1 - x0 - 48;
    let cw = grid_w / GRID_COLS;
    let lead = first_weekday(year, month) as i32;
    let days = days_in_month(year, month) as i32;
    let mut out = [(0u32, 0i32, 0i32, 0i32, 0i32); 42];
    for i in 0..42 {
        let col = i % GRID_COLS;
        let row = i / GRID_COLS;
        let day = i - lead + 1;
        let d = if day >= 1 && day <= days { day as u32 } else { 0 };
        out[i as usize] = (
            d,
            x0 + 24 + col * cw,
            y0 + 100 + row * CELL,
            cw,
            CELL,
        );
    }
    out
}

/// Weekday of the first of the month, 0 = Sunday.
/// 1970-01-01 was a Thursday, so day 0 maps to weekday 4.
pub fn first_weekday(year: i32, month: u32) -> usize {
    let days = saka::days_from_civil(year, month, 1);
    (days + 4).rem_euclid(7) as usize
}

/// `(x, y, w, h)` of the Cancel / OK action capsules.
pub fn actions(card: (i32, i32, i32, i32)) -> [(i32, i32, i32, i32); 2] {
    let (x0, _, x1, y1) = card;
    [
        (x0 + 24, y1 - FOOTER_H - 12, 140, 36),
        (x1 - 164, y1 - FOOTER_H - 12, 140, 36),
    ]
}

/// Dial centre and radius inside the card.
pub fn dial(card: (i32, i32, i32, i32)) -> (f32, f32, f32) {
    let (x0, y0, x1, y1) = card;
    (
        (x0 + x1) as f32 / 2.0,
        (y0 + y1) as f32 / 2.0 + 6.0,
        ((x1 - x0).min(y1 - y0) as f32) * 0.36,
    )
}

/// The twelve dial number positions: `(x, y, value)` where `value` is 1..12
/// for the hour ring and 0..55 in steps of five for the minute ring.
pub fn dial_numbers(card: (i32, i32, i32, i32), phase: ClockPhase) -> [(f32, f32, u32); 12] {
    let (cx, cy, r) = dial(card);
    let ring = match phase {
        ClockPhase::Hour => r * 0.80,
        ClockPhase::Minute => r * 0.78,
    };
    let mut out = [(0.0, 0.0, 0u32); 12];
    for i in 0..12 {
        let a = (i as f32) * std::f32::consts::PI / 6.0 - std::f32::consts::PI / 2.0;
        let value = match phase {
            ClockPhase::Hour => if i == 0 { 12 } else { i as u32 },
            ClockPhase::Minute => (i as u32) * 5,
        };
        out[i] = (cx + a.cos() * ring, cy + a.sin() * ring, value);
    }
    out
}

/// Map a point on the dial to the value under the pointer, if inside the ring.
pub fn dial_hit(card: (i32, i32, i32, i32), phase: ClockPhase, x: i32, y: i32) -> Option<u32> {
    let (cx, cy, r) = dial(card);
    let dx = x as f32 - cx;
    let dy = y as f32 - cy;
    let dist = (dx * dx + dy * dy).sqrt();
    if dist < r * 0.35 || dist > r * 1.02 {
        return None;
    }
    let mut a = dy.atan2(dx) + std::f32::consts::PI / 2.0;
    if a < 0.0 {
        a += 2.0 * std::f32::consts::PI;
    }
    let step = ((a / (std::f32::consts::PI / 6.0)).round() as i32).rem_euclid(12) as usize;
    Some(dial_numbers(card, phase)[step].2)
}

/// Digital `HH : MM` field rects, so a tap on either half switches the
/// clock's active ring. `(hour, minute)`.
pub fn digital_fields(card: (i32, i32, i32, i32)) -> [(i32, i32, i32, i32); 2] {
    let (x0, y0, x1, _) = card;
    let mid = (x0 + x1) / 2;
    [
        (mid - 78, y0 + 16, 68, 44),
        (mid + 10, y0 + 16, 68, 44),
    ]
}

fn inside(rect: (i32, i32, i32, i32), x: i32, y: i32) -> bool {
    x >= rect.0 && x < rect.0 + rect.2 && y >= rect.1 && y < rect.1 + rect.3
}

/// Resolve a point in the calendar modal to an action.
pub fn calendar_hit(card: (i32, i32, i32, i32), year: i32, month: u32, x: i32, y: i32) -> Option<CalendarAction> {
    let header = calendar_header(card);
    if inside(header[0], x, y) {
        return Some(CalendarAction::Prev);
    }
    if inside(header[2], x, y) {
        return Some(CalendarAction::Next);
    }
    let acts = actions(card);
    if inside(acts[0], x, y) {
        return Some(CalendarAction::Cancel);
    }
    if inside(acts[1], x, y) {
        return Some(CalendarAction::Ok);
    }
    for &(day, cx, cy, cw, ch) in &calendar_cells(card, year, month) {
        if day != 0 && inside((cx, cy, cw, ch), x, y) {
            return Some(CalendarAction::Day(day));
        }
    }
    None
}

/// Resolve a point in the clock modal to an action.
pub fn clock_hit(card: (i32, i32, i32, i32), phase: ClockPhase, x: i32, y: i32) -> Option<ClockAction> {
    let acts = actions(card);
    if inside(acts[0], x, y) {
        return Some(ClockAction::Cancel);
    }
    if inside(acts[1], x, y) {
        return Some(ClockAction::Ok);
    }
    let fields = digital_fields(card);
    if inside(fields[0], x, y) {
        return Some(ClockAction::HourField);
    }
    if inside(fields[1], x, y) {
        return Some(ClockAction::MinuteField);
    }
    dial_hit(card, phase, x, y).map(ClockAction::Dial)
}

/// Move a calendar picker by `delta` months with year rollover.
pub fn shift_month(year: i32, month: u32, delta: i32) -> (i32, u32) {
    let total = year * 12 + (month as i32 - 1) + delta;
    (total.div_euclid(12), (total.rem_euclid(12) + 1) as u32)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn first_weekday_matches_known_dates() {
        assert_eq!(first_weekday(1970, 1), 4); // Thursday
        assert_eq!(first_weekday(2026, 11), 0); // 1 Nov 2026 was a Sunday
        assert_eq!(first_weekday(2024, 2), 4); // leap February
    }

    #[test]
    fn month_shift_wraps_both_ways() {
        assert_eq!(shift_month(2026, 1, -1), (2025, 12));
        assert_eq!(shift_month(2026, 12, 1), (2027, 1));
        assert_eq!(shift_month(2026, 6, 12), (2027, 6));
    }

    #[test]
    fn calendar_cells_are_valid_and_inside_the_card() {
        let card = card_rect(760, 974);
        let cells = calendar_cells(card, 2026, 11);
        let days: Vec<u32> = cells.iter().map(|c| c.0).filter(|d| *d > 0).collect();
        assert_eq!(days.len(), 30, "November has 30 days");
        assert_eq!(days.first(), Some(&1));
        assert_eq!(days.last(), Some(&30));
        for &(_, x, y, w, h) in &cells {
            assert!(x >= card.0 && x + w <= card.2);
            assert!(y >= card.1 && y + h <= card.3);
            assert!(w > 0 && h > 0);
        }
    }

    #[test]
    fn dial_numbers_and_hits_agree() {
        let card = card_rect(760, 974);
        for (x, y, value) in dial_numbers(card, ClockPhase::Hour) {
            assert_eq!(dial_hit(card, ClockPhase::Hour, x.round() as i32, y.round() as i32), Some(value));
        }
        for (x, y, value) in dial_numbers(card, ClockPhase::Minute) {
            assert_eq!(dial_hit(card, ClockPhase::Minute, x.round() as i32, y.round() as i32), Some(value));
        }
        let (cx, cy, _) = dial(card);
        assert_eq!(dial_hit(card, ClockPhase::Hour, cx as i32, cy as i32), None);
    }

    #[test]
    fn calendar_hit_resolves_step_day_and_actions() {
        let card = card_rect(760, 974);
        let hdr = calendar_header(card);
        let acts = actions(card);
        assert_eq!(calendar_hit(card, 2026, 11, hdr[0].0 + 4, hdr[0].1 + 4), Some(CalendarAction::Prev));
        assert_eq!(calendar_hit(card, 2026, 11, hdr[2].0 + 4, hdr[2].1 + 4), Some(CalendarAction::Next));
        assert_eq!(calendar_hit(card, 2026, 11, acts[0].0 + 4, acts[0].1 + 4), Some(CalendarAction::Cancel));
        assert_eq!(calendar_hit(card, 2026, 11, acts[1].0 + 4, acts[1].1 + 4), Some(CalendarAction::Ok));
        let cells = calendar_cells(card, 2026, 11);
        let (_, x, y, cw, ch) = cells.iter().find(|c| c.0 == 29).unwrap();
        assert_eq!(calendar_hit(card, 2026, 11, x + cw / 2, y + ch / 2), Some(CalendarAction::Day(29)));
    }

    #[test]
    fn clock_hit_resolves_dial_fields_and_actions() {
        let card = card_rect(760, 974);
        let f = digital_fields(card);
        assert_eq!(clock_hit(card, ClockPhase::Hour, f[0].0 + 4, f[0].1 + 4), Some(ClockAction::HourField));
        assert_eq!(clock_hit(card, ClockPhase::Hour, f[1].0 + 4, f[1].1 + 4), Some(ClockAction::MinuteField));
        let acts = actions(card);
        assert_eq!(clock_hit(card, ClockPhase::Hour, acts[1].0 + 4, acts[1].1 + 4), Some(ClockAction::Ok));
        for (nx, ny, v) in dial_numbers(card, ClockPhase::Minute) {
            assert_eq!(
                clock_hit(card, ClockPhase::Minute, nx.round() as i32, ny.round() as i32),
                Some(ClockAction::Dial(v))
            );
        }
    }

    #[test]
    fn card_is_centred_and_clamped() {
        let (x0, y0, x1, y1) = card_rect(760, 974);
        assert_eq!(x0, (760 - CARD_W) / 2);
        assert_eq!(y0, (974 - CARD_H) / 2);
        assert!(x1 - x0 <= CARD_W && y1 - y0 <= CARD_H);
        let small = card_rect(300, 200);
        assert!(small.0 >= 0 && small.2 <= 300 && small.1 >= 0 && small.3 <= 200);
    }
}
