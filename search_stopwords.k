namespace search_stopwords;

import std;
import .internal.search_stopwords_core;

struct FilterReport {
    ok:      bool = false,
    rc:      i64  = 0,
    kept:    i64  = 0,
    removed: i64  = 0,
}

inline fn stopwords_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "empty input text";
}

inline fn remove_words(text: const u8[:], out: u8[>..]&) -> FilterReport {
    if text.len == 0 {
        return FilterReport { ok: false, rc: 1, kept: 0, removed: 0 };
    }
    var kept:    i64 = 0;
    var removed: i64 = 0;
    var start:   i64 = 0;
    for i in 0..(text.len + 1) {
        if i == text.len || text[i] == 32 {
            if i > start {
                let tok = text[start..i];
                if search_stopwords_core::is_stopword(tok) {
                    removed += 1;
                } else {
                    if kept > 0 { out.push(32); }
                    for j in 0..tok.len { out.push(tok[j]); }
                    kept += 1;
                }
            }
            start = i + 1;
        }
    }
    return FilterReport { ok: true, rc: 0, kept: kept, removed: removed };
}
