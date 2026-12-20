import std;
import language_rouge from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ns = [0, 1, 2, 32];
    let rf = [1, 2];
    for ni in 0..4 {
        let n = ns[ni];
        for hit in 0..2 {
            var c: i64[>..] = [];
            for i in 0..n { c.push(if hit == 1 { (i % 2) + 1 } else { 9 }); }
            let res = language_rouge::compare_summary(c[..], rf[..]);
            let expected = n >= 1 && n <= 32;
            let post = if expected {
                res.rc == 0 && res.f1 >= 0.0 && res.f1 <= 1.0 + 1.0e-12 && (hit == 1 || res.overlap == 0)
            } else {
                res.rc == 1
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
