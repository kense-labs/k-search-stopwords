import std;
import search_stopwords from "..";

fn main() {
    var out: u8[>..] = [];
    let r = search_stopwords::remove_words("the search engine is in k", out);
    assert(r.ok && r.kept == 3 && r.removed == 3 && out[..] == "search engine k");

    var empty: u8[>..] = [];
    let bad = search_stopwords::remove_words("", empty);
    assert(!bad.ok && bad.rc == 1);
    assert(search_stopwords::stopwords_diagnostic(bad.rc) == "empty input text");
    print("E2E OK");
}
