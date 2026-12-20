import std;
import search_stopwords from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    for i in 0..10 {
        var s: const u8[:] = "";
        var exp = true;
        var wk: i64 = 0;
        var wr: i64 = 0;
        if i == 0 { s = ""; exp = false; }
        else if i == 1 { s = "the"; wk = 0; wr = 1; }
        else if i == 2 { s = "the and of"; wk = 0; wr = 3; }
        else if i == 3 { s = "rust"; wk = 1; wr = 0; }
        else if i == 4 { s = "the rust"; wk = 1; wr = 1; }
        else if i == 5 { s = "a fast search in k"; wk = 3; wr = 2; }
        else if i == 6 { s = "to be"; wk = 1; wr = 1; }
        else if i == 7 { s = "is"; wk = 0; wr = 1; }
        else if i == 8 { s = "alpha beta"; wk = 2; wr = 0; }
        else { s = "   "; wk = 0; wr = 0; }
        var out: u8[>..] = [];
        let r = search_stopwords::remove_words(s, out);
        let post = if exp { r.rc == 0 && r.kept == wk && r.removed == wr } else { r.rc > 0 && out.len == 0 };
        law(i, exp, r.ok, post);
    }
}
