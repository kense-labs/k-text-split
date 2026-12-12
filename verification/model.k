import std;
import text_split from "..";
fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    let fields = ["", "a", "汉", "é", "\xe0\x80"]; let separators = [",", "，", "😀", ""]; var k = 0;
    for a in 4 { for b in 5 { for sep in separators { for flag in 2 {
        let left = fields[a]; let right = fields[b]; let src = str(left, sep, right); let keep = flag == 1;
        var parts: text_split::Span[>..] = []; let rc = text_split::split_any(src, sep, keep, parts);
        let want = sep.len != 0 && b < 4; let p = left.len + sep.len;
        var ok = parts.len == 0 && rc == (if sep.len == 0 { -2 } else { p });
        if want {
            let head = keep || a != 0; let tail = keep || b != 0;
            let count = (if head { 1 } else { 0 }) + (if tail { 1 } else { 0 });
            ok = parts.len == count;
            if ok && head { ok = parts[0].start == 0 && parts[0].end == left.len; }
            if ok && tail { ok = parts[count - 1].start == p && parts[count - 1].end == src.len; }
        }
        law(k, want, rc == -1, ok); k += 1;
    } } } }
}
