import std;
import perf_flame from "..";

fn main() {
    let ids = [1, 2, 1];
    let ws = [10, 5, 15];
    let r = perf_flame::fold_stacks(ids[..], ws[..]);
    assert(r.ok && r.unique_stacks == 2 && r.total_weight == 30 && r.hot_weight == 25);

    let bad_w = [10, 0, 5];
    let br = perf_flame::fold_stacks(ids[..], bad_w[..]);
    assert(!br.ok && br.rc == 1);
    assert(perf_flame::flame_diagnostic(br.rc) == "empty stack profile or invalid stack id/weight");
    var emp: i64[>..] = [];
    let e1 = perf_flame::fold_stacks(emp[..], emp[..]);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
