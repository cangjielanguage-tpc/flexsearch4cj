/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexsearch4cj
from std import regex.*

public class Index {

    public static let regex_whitespace: Regex = Regex("[CPSZp\\{\\}]+")
    public static let regex_normalize: Regex = Regex("[\\u0300-\\u036f]")

    public static func pipeline(str: String, normalize: Any, split: Any, c: Bool): Array<String> {
        var s = str
        if (!(s.isEmpty())) {
            if (normalize is Bool) {
                s = replace(s, normalize)
            } else if (normalize is Array<String> && !(normalize as Array<String>).getOrThrow().isEmpty()) {
                s = replace(s, normalize)
            } else if (normalize is Array<Regex>  && !(normalize as Array<Regex>).getOrThrow().isEmpty()) {
                s = replace(s, normalize)
            }
            if (IndexInterface.matcher.isSome()) {
                s = replace(s, IndexInterface.matcher)
            }
            if (IndexInterface.stemmer.isSome()) {
                if (s.size > 1) {
                    s = replace(s, IndexInterface.stemmer)
                }
            }
            if (c && (str.size > 1)) {
                s = collapse(s)
            }
            if (split is Bool || split is String || split is Regex) {
                var words: Array<String> 
                if (split is Regex) {
                    words = (split as Regex).getOrThrow().matcher(s).split()
                } else {
                    words = Array<String>([s])
                }
                if (IndexInterface.filter.isSome()) {
                    return filter(words, (IndexInterface.filter as HashMap<String, String>).getOrThrow())
                } else {
                    return words
                }
            }
        }
        return Array<String>([s])
    }

    public static func normalize(s: String): String {
        var s2 = s
        if (!s.isEmpty()) {
            s2 = s.replace(regex_normalize.string(), "")
        }
        return s2
    }

    public static func init_filter(words: Array<String>): Any {
        var filter: HashMap<String, Int64> = HashMap<String, Int64>()
        for (i in 0..words.size) {
            filter.put(words[i], 1)
        }
        return filter
    }

    public static func init_stemmer_or_matcher(obj: HashMap<String, String>, is_stemmer: Bool): Array<String> {
        var keys: Array<String> = Common.get_keys(obj)
        let length: Int64 = keys.size
        var finalList: ArrayList<String> = ArrayList<String>()
        var removal: String = ""
        for (i in 0..length) {
            let key: String = keys[i]
            let tmp: String = match(obj.get(key)) {
                case Some(v) => v
                case None => ""
            }
            if (!tmp.isEmpty()) {
                if (regex("${is_stemmer}").string().size > 0) {
                    finalList.append("(?!\\b)" + key + "(\\b|_)")
                } else {
                    finalList.append(key)
                }
                finalList.append(tmp)
            } else {
                if (removal.isEmpty()) {
                    removal += "" + key
                } else {
                    removal += "|" + key
                }
            }
        }
        if (!removal.isEmpty()) {
            if (regex("${is_stemmer}").string().size > 0) {
                finalList.append("(?!\\b)(" + removal + ")(\\b|_)")
            } else {
                finalList.append("(" + removal + ")")
            }
            finalList.append("")
        }
        return finalList.toArray()
    }

    public static func replace(str: String, regexp: Array<Any>): String {
        var s = str
        var i = 0
        var len = regexp.size
        if (regexp[0] is Bool) {
            return s
        }
        while (i < len) {
            s = s.replace((regexp[i] as (Regex, String)).getOrThrow()[0].string(), (regexp[i + 1] as (Regex, String)).getOrThrow()[0].string())
            if (s.isEmpty()) {
                break
            }
            i = i + 2
        }
        return s
    }

    public static func regex(str: String): Regex {
        return Regex(str, RegexOption().multiLine())
    }

    public static func collapse(str: String): String {
        var finalStr: String = ""
        var prev: String = ""
        for (i in 0..str.size) {
            let charStr: String = str[i..i + 1]
            if (charStr != prev) {
                prev = charStr
                finalStr += prev
            }
        }
        return finalStr
    }

    // TODO using fast-swap
    public static func filter(words: Array<String>, map: HashMap<String, String>): Array<String> {
        let length: Int64 = words.size
        var filtered: ArrayList<String> = ArrayList<String>()
        for (i in 0..length) {
            let word: String = words[i]
            if (let None <- map.get(word)) {
                filtered.append(word)
            }
        }
        return filtered.toArray()
    }
}
