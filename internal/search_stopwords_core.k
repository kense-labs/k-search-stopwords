namespace search_stopwords_core;

import std;

inline fn is_stopword(w: const u8[:]) -> bool {
    return w == "the" || w == "and" || w == "of" || w == "in" || w == "to" || w == "a" || w == "is";
}
