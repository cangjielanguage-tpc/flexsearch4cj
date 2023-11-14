/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package lang.latin

from std import collection.*
from std import regex.*
import flexsearch4cj.*

public class LangExtra {

    public let rtl: Bool = false
    public var tokenize: String = ""
    public var prefix: String = "(?!\\b)"
    private let regex_vowel: Regex = Regex(prefix + "[aeo]")

    private var pairs: Array<Any> = Array<Any>(
        [(regex_vowel, "")]
    )

    public func encode(str1: String): String {
        var str = str1
        if (!str.isEmpty()) {
            str = LangAdvanced().encode(str, true)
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
        return str
    }
}
