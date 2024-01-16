/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexSearch4cj

from std import collection.*
from std import regex.*

public open class CharsetLatinExtra {
    static let prefix: String = "(?!\\b)"
    static let regex_vowel: Regex = Regex(prefix + "[aeo]")

    protected static let rtl: Bool = false
    protected static let tokenize: String = ""

    /*
     * latin extra coding methods
     * @param string - type of String
     * @return return encoded collection
    */
    protected static func encode(string: String): ArrayList<String> {
        var str: String = string
        var buffer: StringBuilder = StringBuilder()
        if (!str.isEmpty()) {
            for (i in CharsetLatinAdvanced.encode(str, true)) {
                buffer.append(i)
            }
            str = buffer.toString()
            if (str.size > 1) {
                str = regex_vowel.matcher(str).replaceAll("")
            }
            if (str.size > 1) {
                str = collapse(str)
            }
            if (!str.isEmpty()) {
                return ArrayList<String>(str.split(" ", removeEmpty: true))
            }
        }
        return ArrayList<String>(str)
    }
}
