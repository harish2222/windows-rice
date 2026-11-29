// ============================================================================
// Author -: HKDEVS
// Project -: Window-Rice
// Title -: Saka Panchang CLI Tool Entrypoint
// ============================================================================
// Rangalipi saka — Indian national (Saka) calendar converter and full
// Telugu panchangam.
// Usage:
//   saka.exe YYYY-MM-DD           -> "7 Asvina 1948"
//   saka.exe YYYY-MM-DD --long    -> "Asvina 7, Saka 1948"  (era-correct form)
//   saka.exe YYYY-MM-DD --deva    -> "7 आश्विन 1948"         (Devanagari)
//   saka.exe --today [<epoch_days>] -> long form for the bar wrapper; with no
//                               argument it uses the current date
//   saka.exe --panchangam         -> the full panchangam panel for now
//   saka.exe --at 2026-09-29T14:35 --panchangam
//                                 -> the panel for a specific date and time
//   saka.exe --ahead 2mo --panchangam
//   saka.exe --past 3d --panchangam
//                                 -> look ahead / into the past
//
// Offsets are `<n><unit>`: s/min/h/d(day)/w(week)/mo(month)/y(year).
// `--at` and `--ahead`/`--past` compose: the offset is applied to the `--at`
// instant when given, otherwise to the current local time (or a positional
// date, which means local noon).
use std::io::Write;

use saka::{
    LocalSecs, MONTHS, MONTHS_DEVA, Script, StepUnit, civil_from_days, format_local,
    local_from_parts, local_now, local_parts, paksha_at, parse_local_datetime, parse_offset,
    saka_from_greg, step_local, tithi_name_at,
};

const DEFAULT_LAT: f64 = 17.3850; // Hyderabad
const DEFAULT_LON: f64 = 78.4867;
const DEFAULT_TZ: f64 = 5.5; // IST

fn bar(width: usize) -> String {
    "\u{2500}".repeat(width)
}

/// Short Gregorian month name for 1..=12. Out-of-range values from CLI/date
/// math clamp to a real name instead of panicking an array index (CWE-129).
fn month_short_name(month: u32) -> &'static str {
    const NAMES: [&str; 12] = [
        "Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec",
    ];
    let idx = (month as usize).saturating_sub(1).min(NAMES.len() - 1);
    NAMES[idx]
}

/// Parse a `YYYY-MM-DD` positional argument, rejecting month 0/>12 and day
/// 0/>31 instead of silently defaulting them (CWE-129).
fn parse_positional_date(s: &str) -> Option<(i32, u32, u32)> {
    let p: Vec<&str> = s.split('-').collect();
    if p.len() != 3 {
        return None;
    }
    let y: i32 = p[0].parse().unwrap_or(1970);
    let m: u32 = p[1].parse().ok()?;
    let d: u32 = p[2].parse().ok()?;
    if (1..=12).contains(&m) && (1..=31).contains(&d) {
        Some((y, m, d))
    } else {
        None
    }
}

fn render_panel(p: &saka::Panchang, s: Script, viewed: Option<LocalSecs>) -> String {
    let mut o = String::new();
    let rule = bar(52);

    let tithi = p.tithi_name(s);
    let paksha = paksha_at(p.tithi.index, s);
    let nak = s.nakshatra(p.nakshatra.index);
    let yoga = s.yoga(p.yoga.index);
    let kar = s.karana(p.karana_slot);
    let vara = s.vara(p.vara);

    o.push_str(&format!(
        "{vara} \u{00b7} {:02} {} {}\n",
        p.day,
        month_short_name(p.month),
        p.year
    ));
    // Only add the viewed-instant line when the caller actually navigated.
    // The plain "now" panel stays byte-for-byte what the bar has always shown.
    if let Some(local) = viewed {
        o.push_str(&format!("Viewed     {}\n", format_local(local)));
    }
    o.push_str(&format!(
        "{} {} \u{00b7} Saka {} \u{00b7} Vikram Samvat {}\n",
        s.month(p.saka_month),
        p.saka_day,
        p.saka_year,
        p.vikram_year
    ));
    o.push_str(&rule);
    o.push('\n');
    o.push_str(&format!(
        "Tithi      {paksha} {tithi:<22} {:>3.0}% \u{00b7} ends {}\n",
        p.tithi.progress * 100.0,
        p.hhmm(p.tithi.ends_jd)
    ));
    o.push_str(&format!(
        "Nakshatra  {nak:<22} {:>3.0}% \u{00b7} ends {}\n",
        p.nakshatra.progress * 100.0,
        p.hhmm(p.nakshatra.ends_jd)
    ));
    o.push_str(&format!(
        "Yoga       {yoga:<22} {:>3.0}% \u{00b7} ends {}\n",
        p.yoga.progress * 100.0,
        p.hhmm(p.yoga.ends_jd)
    ));
    o.push_str(&format!(
        "Karana     {kar:<22} {}\n",
        if p.karana_first_half {
            "1st half of tithi"
        } else {
            "2nd half of tithi"
        }
    ));
    o.push_str(&format!("Vara       {vara:<22}\n"));
    o.push_str(&format!(
        "Moon       {:<22} {:>3.0}% illuminated ({})\n",
        p.phase_name(),
        p.illum * 100.0,
        p.phase_name_western()
    ));
    o.push_str(&format!(
        "Phase      {:<22} ends {} {}\n",
        p.phase_name_in(s),
        p.day_label_short(p.phase_end_jd),
        p.hhmm(p.phase_end_jd)
    ));

    o.push_str(&format!(
        "Next Phase {:<22} starts {} {}\n",
        s.phase((p.phase_index + 1) % 8),
        p.day_label_short(p.phase_end_jd),
        p.hhmm(p.phase_end_jd)
    ));

    o.push_str(&rule);
    o.push('\n');
    o.push_str(&format!(
        "Amanta     {} (lunar day {} of the month, new moon to new moon)\n",
        s.month(p.amanta_month),
        p.amanta_tithi_day
    ));
    o.push_str(&format!(
        "Purnimanta {} (month running full moon to full moon)\n",
        s.month(p.purnimanta_month)
    ));
    o.push_str(&format!(
        "Era        Saka {} \u{00b7} Vikram Samvat {}\n",
        p.saka_year, p.vikram_year
    ));
    o.push_str(&format!(
        "Sun        sunrise {} \u{00b7} sunset {}\n",
        p.sunrise_jd.map(|j| p.hhmm(j)).unwrap_or("--:--".into()),
        p.sunset_jd.map(|j| p.hhmm(j)).unwrap_or("--:--".into())
    ));
    if let Some(ts) = p.tithi_at_sunrise.as_ref() {
        o.push_str(&format!(
            "Praayana   tithi at sunrise: {} {} {} ({:.0}%)\n",
            ts.index + 1,
            paksha_at(ts.index, s),
            tithi_name_at(ts.index, s),
            ts.progress * 100.0
        ));
    }
    o.push_str(&format!(
        "Next       new moon {} \u{00b7} full moon {}\n",
        p.day_label(p.next_new_moon_jd),
        p.day_label(p.next_full_moon_jd)
    ));
    o
}

fn main() {
    let args: Vec<String> = std::env::args().collect();
    let stdout = std::io::stdout();
    let mut w = stdout.lock();

    let mut epoch_days: Option<i64> = None;
    let mut today = false;
    let mut date: Option<(i32, u32, u32)> = None;
    let mut at: Option<LocalSecs> = None;
    let mut offset: Option<(i32, StepUnit)> = None;
    let mut mode = "short";
    let mut panchangam = false;
    let mut script = Script::Latin;
    let (mut lat, mut lon, mut tz) = (DEFAULT_LAT, DEFAULT_LON, DEFAULT_TZ);

    let mut i = 1;
    while i < args.len() {
        let take = |i: &mut usize| -> Option<String> {
            *i += 1;
            args.get(*i).cloned()
        };
        match args[i].as_str() {
            "--today" => {
                // Optional argument: `saka.exe --today` means "now", and the
                // bar passes no argument at all.
                let maybe = args.get(i + 1).cloned();
                if let Some(v) = maybe
                    && let Ok(n) = v.parse::<i64>()
                {
                    epoch_days = Some(n);
                    i += 1;
                }
                today = true;
            }
            "--at" => {
                if let Some(v) = take(&mut i) {
                    match parse_local_datetime(&v) {
                        Some(local) => at = Some(local),
                        None => {
                            let _ = writeln!(w, "invalid date/time: {v}");
                            return;
                        }
                    }
                }
            }
            "--ahead" => {
                let v = take(&mut i).unwrap_or_else(|| "1d".into());
                match parse_offset(&v) {
                    Some(parsed) => offset = Some(parsed),
                    None => {
                        let _ = writeln!(w, "invalid offset: {v}");
                        return;
                    }
                }
            }
            "--past" => {
                let v = take(&mut i).unwrap_or_else(|| "1d".into());
                match parse_offset(&v) {
                    Some((n, unit)) => offset = Some((-n, unit)),
                    None => {
                        let _ = writeln!(w, "invalid offset: {v}");
                        return;
                    }
                }
            }
            "--long" => mode = "long",
            "--deva" => mode = "deva",
            "--te" => script = Script::Telugu,
            "--panchangam" | "--pan" => panchangam = true,
            "--lat" => lat = take(&mut i).and_then(|v| v.parse().ok()).unwrap_or(lat),
            "--lon" => lon = take(&mut i).and_then(|v| v.parse().ok()).unwrap_or(lon),
            "--tz" => tz = take(&mut i).and_then(|v| v.parse().ok()).unwrap_or(tz),
            _ => {
                if let Some(parsed) = parse_positional_date(&args[i]) {
                    date = Some(parsed);
                }
            }
        }
        i += 1;
    }

    // Resolve the viewed instant: explicit --at, then a positional date at
    // local noon, then a legacy epoch-day argument, then live now.
    let mut local = if let Some(local) = at {
        local
    } else if let Some((y, m, d)) = date {
        local_from_parts(y, m, d, 12, 0, 0)
    } else if let Some(days) = epoch_days {
        let (y, m, d) = civil_from_days(days);
        local_from_parts(y, m, d, 12, 0, 0)
    } else if today || args.len() == 1 {
        local_now(tz)
    } else {
        local_now(tz)
    };
    let navigated = at.is_some() || offset.is_some();
    if let Some((n, unit)) = offset {
        local = step_local(local, unit, n);
    }
    let (y, m, d, _, _, _) = local_parts(local);

    if panchangam {
        let p = saka::Panchang::at_local(local, lat, lon, tz);
        let viewed = navigated.then_some(local);
        let _ = writeln!(w, "{}", render_panel(&p, script, viewed));
        return;
    }

    let (sy, smi, sd) = saka_from_greg(y, m, d);

    match mode {
        "long" => {
            let _ = writeln!(w, "{} {}, Saka {}", MONTHS[smi], sd, sy);
        }
        "deva" => {
            let _ = writeln!(w, "{} {} {}", sd, MONTHS_DEVA[smi], sy);
        }
        _ => {
            let _ = writeln!(w, "{} {} {}", sd, MONTHS[smi], sy);
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn month_short_name_is_total() {
        assert_eq!(month_short_name(1), "Jan");
        assert_eq!(month_short_name(12), "Dec");
        // Out-of-range values clamp instead of panicking an array index.
        assert_eq!(month_short_name(0), "Jan");
        assert_eq!(month_short_name(13), "Dec");
        assert_eq!(month_short_name(u32::MAX), "Dec");
    }

    #[test]
    fn positional_date_rejects_bad_month_and_day() {
        assert_eq!(parse_positional_date("2026-09-29"), Some((2026, 9, 29)));
        assert_eq!(parse_positional_date("2026-9-1"), Some((2026, 9, 1)));
        assert_eq!(parse_positional_date("2026-00-29"), None);
        assert_eq!(parse_positional_date("2026-13-29"), None);
        assert_eq!(parse_positional_date("2026-09-00"), None);
        assert_eq!(parse_positional_date("2026-09-32"), None);
        assert_eq!(parse_positional_date("garbage"), None);
    }
}
