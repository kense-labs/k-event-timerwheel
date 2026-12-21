namespace event_timerwheel;

import std;
import .internal.event_timerwheel_core;

struct TimerWheel {
    now:       i64    = 0,
    count:     i64    = 0,
    active:    i64[8] = [0; 8],
    deadlines: i64[8] = [0; 8],
}

struct TickResult {
    ok:        bool = false,
    rc:        i64  = 0,
    now_after: i64  = 0,
    fired:     i64  = 0,
}

inline fn timerwheel_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "tick advance step must be positive";
}

inline fn add_timer(tw: TimerWheel&, delay: i64) -> i64 {
    if delay <= 0 || tw.count >= 8 { return -1; }
    let id = tw.count;
    tw.active[(id) & 7] = 1;
    tw.deadlines[(id) & 7] = tw.now + delay;
    tw.count += 1;
    return id;
}

inline fn cancel_timer(tw: TimerWheel&, id: i64) {
    if id >= 0 && id < tw.count { tw.active[(id) & 7] = 0; }
}

inline fn advance_tick(tw: TimerWheel&, step: i64) -> TickResult {
    if !event_timerwheel_core::positive_step(step) {
        return TickResult { ok: false, rc: 1, now_after: tw.now, fired: 0 };
    }
    tw.now += step;
    var fired: i64 = 0;
    for i in 0..tw.count {
        if tw.active[i] == 1 && tw.deadlines[i] <= tw.now {
            tw.active[(i) & 7] = 0;
            fired += 1;
        }
    }
    return TickResult { ok: true, rc: 0, now_after: tw.now, fired: fired };
}
