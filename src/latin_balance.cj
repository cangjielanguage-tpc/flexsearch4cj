/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexSearch4cj

from std import collection.*
from std import regex.*

public open class LangBalance {

    public static var rtl: Bool = false
    public static var tokenize: String = ""
    private static let regex_strip: Regex = Regex("[^a-z0-9]+")
    private static var soundex: HashMap<String, String> = HashMap<String, String>([
        ("b", "p"),
        ("v", "f"),
        ("w", "f"),

        ("z", "s"),
        ("x", "s"),
        ("ß", "s"),

        ("d", "t"),
        ("n", "m"),

        ("c", "k"),
        ("g", "k"),
        ("j", "k"),
        ("q", "k"),


        ("i", "e"),
        ("y", "e"),
        ("u", "o")
    ])

    protected static func encode(str1: String): ArrayList<String> {
        var res = str1
        var arr = LangSimple.encode(str1)
        res = String.join(arr.toArray(), delimiter: " ")
        var result: ArrayList<String> = ArrayList<String>()
        if(!res.isEmpty()){
            var words: Array<String> = regex_strip.matcher(res).split()
            var length = words.size
            var count: Int64 = 0
            var i = 0
            while (i < length) {
                if (IndexInterface.filter.isNone()) {
                    res = words[i]
                    var tmp = ""
                    if (!res.isEmpty()) {
                        tmp = res[..1]
                    }
                    var code = ""
                    if (let Some(v) <- soundex.get(tmp)) {
                        code = v
                    } else {
                        code = tmp
                    }
                    var previous = code
                    for (i in 1..res.size) {
                        tmp = res[i..i+1]
                        var current = ""
                        if (let Some(v) <- soundex.get(tmp)) {
                            current = v
                        } else {
                            current = tmp
                        }
                        if (current != previous) {
                            code += current
                            previous = current
                        }
                    }
                    result.insert(count, code)
                    count++
                }
                i++
            }
        }
        return result
    }
}
