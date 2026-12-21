namespace text_split;
import std;
import .internal.text_utf8;
struct Span { start: i64, end: i64 }
inline fn split_diagnostic(rc: i64) -> const u8[:] { if rc == -1 { return "ok"; } if rc == -2 { return "empty separators"; } if rc < -2 { return "invalid separator UTF-8"; } return "invalid input UTF-8"; }
inline fn invalid(s: const u8[:]) -> i64 {
    var d = text_utf8::Decoder { .. }; if !text_utf8::feed(d, s) || !text_utf8::finish(d) { return text_utf8::offset(d); } return -1;
}
// Each separator is one scalar. Malformed separator at byte i returns -3-i.
inline fn split_any(src: const u8[:], seps: const u8[:], keep: bool, parts: Span[>..]&) -> i64 {
    if seps.len == 0 { return -2; } let err = invalid(seps); if err >= 0 { return -3 - err; }
    let bad = invalid(src); if bad >= 0 { return bad; }
    var ascii: bool[128] = [false; 128]; var others: i64[>..] = [];
    each_utf8(seps) { cp => if cp >= 0 && cp < 128 { ascii[cp & 127] = true; } else { others.push(cp); } }
    var start = 0; var pos = 0;
    each_utf8(src) { cp =>
        var matched = false;
        if cp >= 0 && cp < 128 { matched = ascii[cp & 127]; } else { for x in others { if x == cp { matched = true; break; } } }
        let n = if cp < 128 { 1 } else { if cp < 2048 { 2 } else { if cp < 65536 { 3 } else { 4 } } };
        if matched {
            if keep || start < pos { parts.push(Span { start: start, end: pos }); }
            start = pos + n;
        }
        pos += n;
    }
    if keep || start < src.len { parts.push(Span { start: start, end: src.len }); }
    return -1;
}
