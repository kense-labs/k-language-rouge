namespace language_rouge;

import std;
import .internal.language_rouge_core;

struct RougeReport {
    ok:        bool = false,
    rc:        i64  = 0,
    overlap:   i64  = 0,
    precision: f64  = 0.0,
    recall:    f64  = 0.0,
    f1:        f64  = 0.0,
}

inline fn rouge_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "candidate and reference must have length in 1..32";
}

inline fn compare_summary(cand: const i64[:], ref_toks: const i64[:]) -> RougeReport {
    if cand.len < 1 || ref_toks.len < 1 || cand.len > 32 || ref_toks.len > 32 {
        return RougeReport { ok: false, rc: 1, .. };
    }
    var used: bool[32] = [false; 32];
    var ov:   i64      = 0;
    for i in 0..cand.len {
        for j in 0..ref_toks.len {
            if !used[j] && cand[i] == ref_toks[j] {
                used[j] = true;
                ov += 1;
                break;
            }
        }
    }
    let p = (ov * 1.0) / (cand.len * 1.0);
    let r = (ov * 1.0) / (ref_toks.len * 1.0);
    return RougeReport { ok: true, rc: 0, overlap: ov, precision: p, recall: r, f1: language_rouge_core::f1_from(p, r) };
}
