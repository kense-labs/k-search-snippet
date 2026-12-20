import std;
import search_snippet from "..";

fn main() {
    let r = search_snippet::choose_excerpt("abxxyyxx", 120, 3); // 'x' = 120
    assert(r.ok && r.start == 1 && r.end == 4 && r.hits == 2);

    let bad = search_snippet::choose_excerpt("abc", 97, 0);
    assert(!bad.ok && bad.rc == 1);
    assert(search_snippet::snippet_diagnostic(bad.rc) == "empty document or non-positive window length");
    print("E2E OK");
}
