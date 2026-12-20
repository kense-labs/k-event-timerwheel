import std;
import event_timerwheel from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for cancel0 in 0..2 {
        for step in -1..6 {
            var tw = event_timerwheel::TimerWheel { .. };
            let id0 = event_timerwheel::add_timer(tw, 2);
            let _ = event_timerwheel::add_timer(tw, 4);
            if cancel0 == 1 { event_timerwheel::cancel_timer(tw, id0); }
            let exp = step > 0;
            var wf: i64 = 0;
            if cancel0 == 0 && step >= 2 { wf += 1; }
            if step >= 4 { wf += 1; }
            let r = event_timerwheel::advance_tick(tw, step);
            let post = if exp { r.rc == 0 && r.now_after == step && r.fired == wf } else { r.rc == 1 && tw.now == 0 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
