/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexSearch4cj

from std import regex.*

public let regex_whitespace: Regex = Regex("[CPSZp\\{\\}]+")
public let regex_normalize: Regex = Regex("[\u{0300}-\u{036f}]")

public func pipeline(
    string: String,
    normalize: ?Array<(Regex, String)>,
    split: ?Regex,
    _collapse: Bool,
    normalizeStr!: ?Array<(String, String)> = None
): ArrayList<String> {
    var str: String = string
    if (let Some(v) <- normalize) {
        str = replace(str, v)
    }
    if (let Some(v) <- normalizeStr) {
        str = replace(str, v)
    }
    if (let Some(v) <- ThreadLocalMatcher.get()) {
        str = replace(str, v)
    }
    if (let Some(v) <- ThreadLocalStemmer.get()) {
        if (str.size > 1) {
            str = replace(str, v)
        }
    }
    if (_collapse && str.size > 1) {
        str = collapse(str)
    }
    if (let Some(v) <- split) {
        let words = ArrayList<String>(if (v.string().size == 0) {
            str.split("")
        } else {
            v.matcher(str).split()
        })
        return match (ThreadLocalFilter.get()) {
            case Some(f) => filter(words, f)
            case _ => words
        }
    }
    return ArrayList([str])
}

public func normalize(str: String): String {
    // regex_normalize.matcher(str).replaceAll("") // cangjie regex for unicode is bad
    let arr = str.toRuneArray() |> filter<Rune> {
        r =>
        let unicode = UInt32(r)
        unicode < 0x0300 || unicode > 0x036f
    } |> collectArray
    String(arr)
}

public func replace(str: String, replaceGroup: Iterable<(Regex, String)>): String {
    var s = str
    for ((reg, target) in replaceGroup) {
        s = reg.matcher(s).replaceAll(target)
    }
    return s
}

public func replace(str: String, replaceGroup: Iterable<(String, String)>): String {
    var s = str
    for ((origin, target) in replaceGroup) {
        s = s.replace(origin, target)
    }
    return s
}

public func collapse(str: String): String {
    let arr = str.toRuneArray()
    if (arr.size <= 1) {
        return str
    }

    var lastValidOffset = 0
    for (forward in 1..arr.size) {
        if (arr[lastValidOffset] == arr[forward]) {
            continue
        } else {
            lastValidOffset++
            arr[lastValidOffset] = arr[forward]
        }
    }

    return String(arr[..=lastValidOffset])
}

public func filter(words: ArrayList<String>, filterMap: HashMap<String, Int64>): ArrayList<String> {
    var filtered: ArrayList<String> = ArrayList<String>()
    for (word in words) {
        if (!filterMap.contains(word)) {
            filtered.append(word)
        }
    }
    return filtered
}

public func regex(str: String): Regex {
    return Regex(str, RegexOption())
}

public func initFilter(words: ArrayList<String>): HashMap<String, Int> {
    words |> map<String, (String, Int)> {w => (w, 1)} |> collectHashMap
}

public func initStemmerOrMatcher(obj: HashMap<String, String>, is_stemmer: Bool): ArrayList<(String, String)> {
    var keys: Array<String> = obj.keys().toArray()
    var finalList: ArrayList<(String, String)> = ArrayList()
    var removal: String = ""
    for (key in keys) {
        if (let Some(tmp) <- obj.get(key)) {
            var reg: String
            if (is_stemmer) {
                reg = "(?!\\b)" + key + "(\\b|_)"
            } else {
                reg = key
            }
            finalList.append((reg, tmp))
        } else {
            if (!removal.isEmpty()) {
                removal += "|" + key
            }
        }
    }
    if (!removal.isEmpty()) {
        var reg: String
        if (is_stemmer) {
            reg = "(?!\\b)(" + removal + ")(\\b|_)"
        } else {
            reg = "(" + removal + ")"
        }
        finalList.append((reg, ""))
    }
    return finalList
}

public interface LanguageOptions {
    prop stemmer: HashMap<String, String>
    prop filter: ArrayList<String>
    prop matcher: HashMap<String, String>
}
