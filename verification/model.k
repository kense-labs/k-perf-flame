import std;
import perf_flame from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for s1 in 1..3 {
        for w0 in 0..3 {
            for w1 in 1..3 {
                let ids = [1, s1];
                let ws = [w0 * 5, w1 * 5];
                let exp = w0 > 0;
                let want_u = if s1 == 1 { 1 } else { 2 };
                let want_hot = if s1 == 1 { (w0 + w1) * 5 } else { max(w0, w1) * 5 };
                let r = perf_flame::fold_stacks(ids[..], ws[..]);
                let post = if exp { r.rc == 0 && r.unique_stacks == want_u && r.hot_weight == want_hot && r.total_weight == (w0 + w1) * 5 } else { r.rc == 1 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
