namespace search_snippet_core;

import std;

fn count_char(s: const u8[:], lo: i64, hi: i64, ch: u8) -> i64 {
    var c: i64 = 0;
    for i in lo..hi { if s[i] == ch { c += 1; } }
    return c;
}
