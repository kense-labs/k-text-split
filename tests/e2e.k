import std;
import text_split from "..";
fn main() {
    let s = "，中,,é😀"; let seps = ",，😀,";
    var a: text_split::Span[>..] = []; assert(text_split::split_any(s, seps, true, a) == -1 && a.len == 5);
    assert(a[0].end == 0 && s[a[1].start..a[1].end] == "中" && a[2].start == a[2].end && s[a[3].start..a[3].end] == "é" && a[4].start == s.len);
    assert(text_split::split_any("中,\xe4\xb8", seps, true, a) == 4 && a.len == 5);
    assert(text_split::split_diagnostic(text_split::split_any(s, ",\xff", false, a)) == "invalid separator UTF-8" && a.len == 5);
    var b: text_split::Span[>..] = []; assert(text_split::split_any(s, seps, false, b) == -1 && b.len == 2 && b[1].start == a[3].start);
    assert(text_split::split_any("", seps, true, b) == -1 && b.len == 3 && b[2].end == 0);
    assert(text_split::split_any("", seps, false, b) == -1 && b.len == 3);
    assert(text_split::split_any(s, seps, true, b) == -1 && b.len == 8 && b[6].end == a[3].end);
    print("E2E OK");
}
