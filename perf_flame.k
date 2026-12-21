namespace perf_flame;

import std;
import .internal.perf_flame_core;

struct FlameSummary {
    ok:            bool = false,
    rc:            i64  = 0,
    unique_stacks: i64  = 0,
    total_weight:  i64  = 0,
    hot_weight:    i64  = 0,
}

inline fn flame_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "empty stack profile or invalid stack id/weight";
}

inline fn fold_stacks(stack_ids: const i64[:], weights: const i64[:]) -> FlameSummary {
    if stack_ids.len == 0 || stack_ids.len != weights.len || stack_ids.len > 16 {
        return FlameSummary { ok: false, rc: 1, .. };
    }
    var uniq_id: i64[16] = [0; 16];
    var uniq_w:  i64[16] = [0; 16];
    var ucount:  i64     = 0;
    var total:   i64     = 0;
    for i in 0..stack_ids.len {
        let sid = stack_ids[i];
        let w = weights[i];
        if sid <= 0 || w <= 0 {
            return FlameSummary { ok: false, rc: 1, .. };
        }
        let raw = perf_flame_core::find_id(uniq_id[..], ucount, sid);
        let found = if raw >= 0 && raw < 16 { raw } else { -1 };
        if found >= 0 { uniq_w[found] += w; }
        else {
            uniq_id[ucount & 15] = sid;
            uniq_w[ucount & 15] = w;
            ucount += 1;
        }
        total += w;
    }
    var hot: i64 = 0;
    for i in 0..ucount {
        let wv = uniq_w[i & 15];
        if wv > hot { hot = wv; }
    }
    return FlameSummary { ok: true, rc: 0, unique_stacks: ucount, total_weight: total, hot_weight: hot };
}
