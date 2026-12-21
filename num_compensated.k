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

inline fn comp_add(s: CompSum&, x: i64) {
    num_compensated_core::add_split(s.hi, s.lo, x);
    s.count += 1;
}

inline fn comp_merge(a: CompSum, b: CompSum) -> CompSum {
    var hi = a.hi + b.hi;
    var lo = a.lo;
    num_compensated_core::add_split(hi, lo, b.lo);
    return CompSum { hi: hi, lo: lo, count: a.count + b.count };
}

inline fn kahan_sum_f64(vals: const f64[:], out: f64&) -> i64 {
    out = 0.0;
    if vals.len == 0 { return 1; }
    var sum: f64 = 0.0;
    var c: f64 = 0.0;
    for i in vals.len {
        let y = vals[i] - c;
        let t = sum + y;
        c = (t - sum) - y;
        sum = t;
    }
    out = sum;
    return 0;
}

inline fn neumaier_sum_f64(vals: const f64[:], out: f64&) -> i64 {
    out = 0.0;
    if vals.len == 0 { return 1; }
    var sum: f64 = 0.0;
    var c: f64 = 0.0;
    for i in vals.len {
        let x = vals[i];
        let t = sum + x;
        let abs_s = if sum < 0.0 { -sum } else { sum };
        let abs_x = if x < 0.0 { -x } else { x };
        if abs_s >= abs_x {
            c += (sum - t) + x;
        } else {
            c += (x - t) + sum;
        }
        sum = t;
    }
    out = sum + c;
    return 0;
}

inline fn mean_stable(vals: const i64[:], out: f64&) -> i64 {
    out = 0.0;
    var s = CompSum { .. };
    let rc = sum_stable(vals, s);
    if rc != 0 { return rc; }
    out = (recombine(s) as f64) / s.count;
    return 0;
}
