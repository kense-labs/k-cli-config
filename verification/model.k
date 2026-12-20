import std;
import cli_config from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for mask in 0..16 {
        for req_i in 0..2 {
            let d = (mask & 1) != 0;
            let f = (mask & 2) != 0;
            let e = (mask & 4) != 0;
            let c = (mask & 8) != 0;
            let req = req_i == 1;
            let cnt = (if d { 1 } else { 0 }) + (if f { 1 } else { 0 }) + (if e { 1 } else { 0 }) + (if c { 1 } else { 0 });
            let exp = cnt > 0 || !req;
            let want_src = if c { 3 } else if e { 2 } else if f { 1 } else if d { 4 } else { 0 };
            let want_ov = if cnt > 0 { cnt - 1 } else { 0 };
            let r = cli_config::locate_option(d, f, e, c, req);
            let post = if exp {
                r.rc == 0 && r.source == want_src && r.overrides == want_ov
            } else {
                r.rc == 1 && r.source == 0
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
