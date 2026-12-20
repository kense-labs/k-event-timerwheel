import std;
import event_timerwheel from "..";

fn main() {
    var tw = event_timerwheel::TimerWheel { .. };
    let t1 = event_timerwheel::add_timer(tw, 3);
    let t2 = event_timerwheel::add_timer(tw, 5);
    event_timerwheel::cancel_timer(tw, t2);
    let r = event_timerwheel::advance_tick(tw, 3);
    assert(r.ok && r.now_after == 3 && r.fired == 1 && t1 == 0);

    let bad = event_timerwheel::advance_tick(tw, 0);
    assert(!bad.ok && bad.rc == 1);
    assert(event_timerwheel::timerwheel_diagnostic(bad.rc) == "tick advance step must be positive");
    print("E2E OK");
}
