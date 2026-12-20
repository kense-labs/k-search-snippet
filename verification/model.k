import std;
import search_snippet from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for di in 0..4 {
        let doc = if di == 0 { "" } else if di == 1 { "aaba" } else if di == 2 { "bbaa" } else { "bbbb" };
        for w in 0..5 {
            let exp = di > 0 && w > 0;
            let eff = if w < doc.len { w } else { doc.len };
            var ws: i64 = 0;
            var wh: i64 = 0;
            if exp {
                for s in 0..(doc.len - eff + 1) {
                    var c: i64 = 0;
                    for j in s..(s + eff) { if doc[j] == 97 { c += 1; } }
                    if c > wh { wh = c; ws = s; }
                }
            }
            let r = search_snippet::choose_excerpt(doc, 97, w);
            let post = if exp { r.rc == 0 && r.start == ws && r.end == (ws + eff) && r.hits == wh } else { r.rc > 0 && r.end == 0 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
