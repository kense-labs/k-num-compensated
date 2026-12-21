import std;
import num_compensated from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var k: i64 = 0;
    let pool: i64[5] = [10000000, -500000, 7, -10000000, 499993];
    for n in 0..6 {
        for rev in 0..2 {
            var arr:   i64[>..] = [];
            var ref_s: i64      = 0;
            for i in n {
                let idx = if rev == 0 { i } else { n - 1 - i };
                arr.push(pool[idx]);
                ref_s += pool[idx];
            }
            let want = n > 0;
            var res = num_compensated::CompSum { .. };
            let rc = num_compensated::sum_stable(arr[..], res);
            var ok = true;
            if want {
                if rc != 0 || res.count != n || num_compensated::recombine(res) != ref_s { ok = false; }
            } else {
                if rc == 0 || res.count != 0 { ok = false; }
            }
            law(k, want, rc == 0, ok);
            k += 1;
        }
    }
    // Exercise comp_add, comp_merge, kahan_sum_f64, neumaier_sum_f64, mean_stable
    var a = num_compensated::CompSum { .. };
    var b = num_compensated::CompSum { .. };
    num_compensated::comp_add(a, 1000000);
    num_compensated::comp_add(b, 500000);
    let m = num_compensated::comp_merge(a, b);
    law(k, true, m.count == 2, num_compensated::recombine(m) == 1500000);
    k += 1;
    let fseq: f64[4] = [1.0e16, 1.0, -1.0e16, 2.0];
    var fk: f64 = 0.0;
    let rck = num_compensated::kahan_sum_f64(fseq[..], fk);
    law(k, true, rck == 0, rck == 0);
    k += 1;
    var fn_: f64 = 0.0;
    let rcn = num_compensated::neumaier_sum_f64(fseq[..], fn_);
    law(k, true, rcn == 0, rcn == 0 && fn_ == 3.0);
    k += 1;
    var fm: f64 = 0.0;
    let rcm = num_compensated::mean_stable(pool[..], fm);
    law(k, true, rcm == 0, rcm == 0 && fm == 0.0);
}
