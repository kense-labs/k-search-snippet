namespace search_snippet_core;

import std;

inline fn _k_at(b: const u8[:], i: i64) -> u8 {
    return if i >= 0 && i < b.len { b[i] } else { 0 };
}
inline fn count_char(s: const u8[:], lo: i64, hi: i64, ch: u8) -> i64 {
    var c: i64 = 0;
    for i in lo..hi { if _k_at(s[..], i) == ch { c += 1; } }
    return c;
}
