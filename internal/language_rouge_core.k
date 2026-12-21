namespace language_rouge_core;

import std;

inline fn f1_from(p: f64, r: f64) -> f64 {
    return if p + r > 0.0 { 2.0 * p * r / (p + r) } else { 0.0 };
}
