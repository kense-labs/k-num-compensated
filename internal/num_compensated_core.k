namespace num_compensated_core;
import std;

inline fn add_split(hi: i64&, lo: i64&, x: i64) {
    let base: i64 = 1000000;
    let x_hi = x / base;
    let x_lo = x - x_hi * base;
    hi += x_hi;
    lo += x_lo;
    if lo >= base || lo <= -base {
        let carry = lo / base;
        hi += carry;
        lo -= carry * base;
    }
    if hi > 0 && lo < 0 {
        hi -= 1;
        lo += base;
    } else if hi < 0 && lo > 0 {
        hi += 1;
        lo -= base;
    }
}
