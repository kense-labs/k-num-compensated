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
}
