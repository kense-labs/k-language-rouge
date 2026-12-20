import std;
import math;
import language_rouge from "..";

fn main() {
    let c = [1, 2];
    let r = [1, 2, 3, 4];
    let res = language_rouge::compare_summary(c[..], r[..]);
    assert(res.ok && res.overlap == 2 && abs(res.precision - 1.0) < 1.0e-12 && abs(res.recall - 0.5) < 1.0e-12 && abs(res.f1 - (2.0 / 3.0)) < 1.0e-12);

    var empty: i64[>..] = [];
    let bad = language_rouge::compare_summary(empty[..], r[..]);
    assert(!bad.ok && bad.rc == 1);
    assert(language_rouge::rouge_diagnostic(bad.rc) == "candidate and reference must have length in 1..32");
    print("E2E OK");
}
