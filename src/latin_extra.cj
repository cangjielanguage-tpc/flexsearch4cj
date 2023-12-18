/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexSearch4cj

from std import collection.*
from std import regex.*

public open class LangExtra {

    public static var rtl: Bool = false
    public static var tokenize: String = ""
    public static var prefix: String = "(?!\\b)"
    private static let regex_vowel: Regex = Regex(prefix + "[aeo]")

    protected static func encode(str1: String): ArrayList<String> {
        var str = str1
        var buffer = StringBuilder()
        if (!str.isEmpty()) {
            for (i in LangAdvanced.encode(str, true)) {
                buffer.append(i)
            }
            str = buffer.toString()
            if (str.size > 1) {
                str = regex_vowel.matcher(str).replaceAll("")
            }
            if (str.size > 1) {
                str = Index.collapse(str)
            }
            if (!str.isEmpty()) {
                return ArrayList<String>(str.split(" ", removeEmpty: true))
            }
        }
        return ArrayList<String>(str)
    }
}

