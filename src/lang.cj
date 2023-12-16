/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexSearch4cj
from std import regex.*

public class Index {

    public static let regex_whitespace: Regex = Regex("[CPSZp\\{\\}]+")
    public static let regex_normalize: Regex = Regex("[\u{0300}-\u{036f}]")

    private static func judgeValue(str: String, c: Bool): ArrayList<String> {
        var arr: ArrayList<String> = ArrayList<String>()
        var s = str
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
        arr.append(s)
        return arr
    }

    private static func judgeSplitBool(result: ArrayList<String>, split: Bool): ArrayList<String> {
        if (split) {
            if (IndexInterface.filter.isSome()) {
                return filter(result, IndexInterface.filter.getOrThrow())
            } else {
                return result
            }
        }
        return result
    }

    private static func judgeSplitString(str: String, result: ArrayList<String>, split: String): ArrayList<String> {
        if (split == "") {
            let words: Array<String> = str.split(split)
            var wordsArr: ArrayList<String> = ArrayList<String>(words)
            if (IndexInterface.filter.isSome()) {
                return filter(wordsArr, IndexInterface.filter.getOrThrow())
            } else {
                return wordsArr
            }
        }
        return result
    }

    private static func judgeSplitRegex(str: String, result: ArrayList<String>, split: ?Regex): ArrayList<String> {
        if (split.isSome()) {
            let words: Array<String> = split.getOrThrow().matcher(str).split()
            var wordsArr: ArrayList<String> = ArrayList<String>(words)
            if (IndexInterface.filter.isSome()) {
                return filter(wordsArr, IndexInterface.filter.getOrThrow())
            } else {
                return wordsArr
            }
        }
        return result
    }

    public static func pipeline(str: String, _: Bool, split: Bool, c: Bool): ArrayList<String> {
        let result = judgeValue(str, c)
        return judgeSplitBool(result, split)
    }

    public static func pipeline(str: String, normalize: ?ArrayList<String>, split: Bool, c: Bool): ArrayList<String> {
        var s: String = str
        if (normalize.isSome()) {
            s = replace(s, normalize)
        }
        let result = judgeValue(s, c)
        return judgeSplitBool(result, split)
    }

    public static func pipeline(str: String, normalize: ?ArrayList<Regex>, split: Bool, c: Bool): ArrayList<String> {
        var s: String = str
        if (normalize.isSome()) {
            s = replace(s, normalize)
        }
        let result = judgeValue(s, c)
        return judgeSplitBool(result, split)
    }

    public static func pipeline(str: String, _: Bool, split: String, c: Bool): ArrayList<String> {
        let result = judgeValue(str, c)
        return judgeSplitString(str, result, split)
    }

    public static func pipeline(str: String, normalize: ?ArrayList<String>, split: String, c: Bool): ArrayList<String> {
        var s: String = str
        if (normalize.isSome()) {
            s = replace(s, normalize)
        }
        let result = judgeValue(s, c)
        return judgeSplitString(s, result, split)
    }

    public static func pipeline(str: String, normalize: ?ArrayList<Regex>, split: String, c: Bool): ArrayList<String> {
        var s: String = str
        if (normalize.isSome()) {
            s = replace(s, normalize)
        }
        let result = judgeValue(s, c)
        return judgeSplitString(str, result, split)
    }

    public static func pipeline(str: String, _: Bool, split: Regex, c: Bool): ArrayList<String> {
        let result = judgeValue(str, c)
        return judgeSplitRegex(str, result, split)
    }

    public static func pipeline(str: String, normalize: ?ArrayList<String>, split: Regex, c: Bool): ArrayList<String> {
        var s: String = str
        if (normalize.isSome()) {
            s = replace(s, normalize)
        }
        let result = judgeValue(s, c)
        return judgeSplitRegex(s, result, split)
    }

    public static func pipeline(str: String, normalize: ?ArrayList<Regex>, split: Regex, c: Bool): ArrayList<String> {
        var s: String = str
        if (normalize.isSome()) {
            s = replace(s, normalize)
        }
        let result = judgeValue(s, c)
        return judgeSplitRegex(str, result, split)
    }

    public static func normalize(s: String): String {
        var res = ""
        if (!s.isEmpty()) {
            res = regex_normalize.matcher(s).replaceAll("")
        }
        return res
    }

    public static func initFilter(words: ArrayList<String>): JsonObject {
        var filter: JsonObject = Common.createObject()
        for (i in 0..words.size) {
            filter.put(words[i], JsonValue.fromStr("1"))
        }
        return filter
    }

    public static func initStemmerOrMatcher(obj: HashMap<String, String>, is_stemmer: Bool): ArrayList<Any> {
        var keys: Array<String> = obj.keys().toArray()
        var finalList: ArrayList<Any> = ArrayList<Any>()
        var removal: String = ""
        var count = 0
        for (key in keys) {
            var tmp: ?String = obj.get(key)
            if (tmp.isSome()) {
                var reg: String
                if (is_stemmer) {
                    reg = "(?!\\b)" + key + "(\\b|_)"
                } else {
                    reg = key
                }
                finalList.insert(count, regex(reg))
                count++
                finalList.insert(count, tmp)
                count++
            } else {
                if (removal.isEmpty()) {
                    removal += ""
                } else{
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
            finalList.insert(count, regex(reg))
            count++
            finalList.insert(count, "")
        }
        return finalList
    }

    public static func replace(str: String, regexp: ?ArrayList<String>): String {
        var s = str
        match (regexp) {
            case Some(v) =>
                let len = v.size
                var i = 0
                while (i < len) {
                    match (v.get(i + 1)) {
                        case Some(_) => s = s.replace(v[i], v[i + 1])
                        case None => break
                    }
                    i = i + 2
                }
                return s
            case None => return s
        }
    }

    public static func replace(str: String, regexp: ?ArrayList<Regex>): String {
        var s = str
        match (regexp) {
            case Some(v) =>
                let len = v.size
                var i = 0
                while (i < len) {
                    match (v.get(i + 1)) {
                        case Some(_) => 
                            let array1: ArrayList<String> = ArrayList<String>()
                            let array2: ArrayList<String> = ArrayList<String>()
                            try {
                                for(a1 in v[i].matcher(s).findAll().getOrThrow()) {
                                    array1.append(a1.matchStr())
                                }
                                for(a2 in v[i + 1].matcher(s).findAll().getOrThrow()) {
                                    array1.append(a2.matchStr())
                                }
                            } catch (e: NoneValueException) {
                                break
                            }
                            var i1 = 0
                            while (true) {
                                if (!array1.contains(array1[i1]) || !array1.contains(array2[i1])) {
                                    break
                                }
                                s = s.replace(array1[i1], array2[i1])
                                i1 = i1 + 1
                            }
                        case None => break
                    }
                    i = i + 2
                }
                return s
            case None => return s
        }
    }

    public static func replace(str: String, regex: ArrayList<Regex>, regexString: ArrayList<String>): String {
        var s = str
        let len = regex.size
        var i = 0
        while (i < len) {
            s = regex[i].matcher(s).replaceAll(regexString[i])
            i = i + 1
        }
        return s
    }

    public static func regex(str: String): Regex {
        return Regex(str, RegexOption())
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
    public static func filter(words: ArrayList<String>, map: HashMap<String, String>): ArrayList<String> {
        let length: Int64 = words.size
        var filtered: ArrayList<String> = ArrayList<String>()
        for (i in 0..length) {
            let word: String = words[i]
            if (let None <- map.get(word)) {
                filtered.append(word)
            }
        }
        return filtered
    }
}
