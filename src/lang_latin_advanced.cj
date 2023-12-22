/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexSearch4cj

from std import collection.*
from std import regex.*

public open class LangLatinAdvanced {
    public static var rtl: Bool = false
    public static var tokenize: String = ""
    private static var pairs: Array<(Regex, String)> = [
        (Regex("ae"), "a"),
        (Regex("oe"), "o"),
        (Regex("sh"), "s"),
        (Regex("th"), "t"),
        (Regex("ph"), "f"),
        (Regex("pf"), "f"),
        (Regex("(?![aeo])h(?![aeo])"), ""),
        (Regex("(?!^[aeo])h(?!^[aeo])"), "")
    ]

    public static func encode(str1: String): ArrayList<String> {
        encode(str1, false)
    }

    public static func encode(str1: String, _skip_postprocessing: Bool): ArrayList<String> {
        var res = str1
        let result: ArrayList<String> = ArrayList<String>()
        if (!res.isEmpty()) {
            var arr = LangLatinBalance.encode(str1)
            res = String.join(arr.toArray(), delimiter: " ")
            if (res.size > 2) {
                res = replace(res, pairs)
            }
            if (!_skip_postprocessing) {
                if (res.size > 1) {
                    res = collapse(res)
                }
                if (!res.isEmpty()) {
                    return ArrayList<String>(res.split(" ", removeEmpty: true))
                }
            }
        }
        result.append(res)
        return result
    }
}
