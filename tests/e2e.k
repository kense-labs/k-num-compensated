import std;
import num_compensated from "..";

fn main() {
    // 01: large + small + -large preserves small exactly regardless of order
    let seq1: i64[4] = [1000000000, 1, 2, -1000000000];
    let seq2: i64[4] = [-1000000000, 2, 1000000000, 1];
    var s1 = num_compensated::CompSum { .. };
    var s2 = num_compensated::CompSum { .. };
    assert(num_compensated::sum_stable(seq1[..], s1) == 0);
    assert(num_compensated::sum_stable(seq2[..], s2) == 0);
    assert(s1.hi == 0 && s1.lo == 3 && s1.hi == s2.hi && s1.lo == s2.lo);

    // 02: empty slice diagnostic
    var empty: i64[>..] = [];
    let rc_e = num_compensated::sum_stable(empty[..], s1);
    assert(rc_e == 1 && num_compensated::compensated_diagnostic(rc_e) == "empty input series");

    // 03: single-element slice succeeds
    let one: i64[1] = [2500007];
    assert(num_compensated::sum_stable(one[..], s1) == 0 && s1.hi == 2 && s1.lo == 500007 && num_compensated::recombine(s1) == 2500007);

    // 04: lo carry normalization across base 1000000 boundary
    let carry_seq: i64[2] = [600000, 600000];
    assert(num_compensated::sum_stable(carry_seq[..], s1) == 0 && s1.hi == 1 && s1.lo == 200000);
    assert(num_compensated::compensated_diagnostic(0) == "ok");
    print("E2E OK");
}
