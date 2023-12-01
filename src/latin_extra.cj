/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexSearch4cj

from std import collection.*
from std import regex.*

public class LangExtra {

    public static var rtl: Bool = false
    public static var tokenize: String = ""
    public static var prefix: String = "(?!\\b)"
    private static let regex_vowel: Regex = Regex(prefix + "[aeo]")

    public static func encode(str1: String): ArrayList<String> {
        var str = str1
        if (!str.isEmpty()) {
            str = LangAdvanced.encode(str, true).toString()
            if (str.size > 1) {
                str = regex_vowel.matcher(str).replaceAll("")
            }
            if (str.size > 1) {
                str = Index.collapse(str)
            }
            if (!str.isEmpty()) {
                str = str.split(" ", removeEmpty: true).toString()
            }
        }
        return ArrayList<String>(str)
    }
}

