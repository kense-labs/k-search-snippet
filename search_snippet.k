namespace search_snippet;

import std;
import .internal.search_snippet_core;

struct Excerpt {
    ok:    bool = false,
    rc:    i64  = 0,
    start: i64  = 0,
    end:   i64  = 0,
    hits:  i64  = 0,
}

inline fn snippet_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "empty document or non-positive window length";
}

inline fn choose_excerpt(doc: const u8[:], target: u8, win_len: i64) -> Excerpt {
    if doc.len == 0 || win_len <= 0 {
        return Excerpt { ok: false, rc: 1, start: 0, end: 0, hits: 0 };
    }
    let eff = if win_len < doc.len { win_len } else { doc.len };
    var best_start: i64 = 0;
    var best_score = search_snippet_core::count_char(doc, 0, eff, target);
    for s in 1..(doc.len - eff + 1) {
        let score = search_snippet_core::count_char(doc, s, s + eff, target);
        if score > best_score {
            best_score = score;
            best_start = s;
        }
    }
    return Excerpt { ok: true, rc: 0, start: best_start, end: best_start + eff, hits: best_score };
}
