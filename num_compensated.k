namespace num_compensated;
import std;
import .internal.num_compensated_core;

struct CompSum {
    hi:    i64 = 0,
    lo:    i64 = 0,
    count: i64 = 0,
}

inline fn compensated_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "empty input series";
}

inline fn sum_stable(vals: const i64[:], out: CompSum&) -> i64 {
    out = CompSum { .. };
    if vals.len == 0 { return 1; }
    var hi: i64 = 0;
    var lo: i64 = 0;
    for i in vals.len {
        num_compensated_core::add_split(hi, lo, vals[i]);
    }
    out = CompSum { hi: hi, lo: lo, count: vals.len };
    return 0;
}

inline fn recombine(s: CompSum) -> i64 {
    return s.hi * 1000000 + s.lo;
}
