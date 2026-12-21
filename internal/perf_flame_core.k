namespace perf_flame_core;

import std;

inline fn find_id(ids: const i64[:], n: i64, id: i64) -> i64 {
    let lim = if n < ids.len { n } else { ids.len };
    for i in 0..lim {
        if ids[i] == id { return i; }
    }
    return -1;
}
