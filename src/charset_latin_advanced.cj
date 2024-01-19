/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexSearch4cj

from std import collection.*
from std import regex.*

public open class CharsetLatinAdvanced {
    static let pairs: Array<(Regex, String)> = [
        (Regex("ae"), "a"),
        (Regex("oe"), "o"),
        (Regex("sh"), "s"),
        (Regex("th"), "t"),
        (Regex("ph"), "f"),
        (Regex("pf"), "f"),
        (Regex("(?![aeo])h(?![aeo])"), ""),
        (Regex("(?!^[aeo])h(?!^[aeo])"), "")
    ]

    protected static let rtl: Bool = false
    protected static let tokenize: String = ""

    /*
     * latin advanced coding methods
     * @param str1 - type of String
     * @return return encoded collection
    */
    protected static func encode(str1: String): ArrayList<String> {
        encode(str1, false)
    }
    static func encode(str1: String, _skip_postprocessing: Bool): ArrayList<String> {
        var res: String = str1
        let result: ArrayList<String> = ArrayList<String>()
        if (!res.isEmpty()) {
            let arr: ArrayList<String> = CharsetLatinBalance.encode(str1)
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
