/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexSearch4cj

from std import collection.*
from std import regex.*
from std import format.*

public open class LangSimple {
    public static var rtl: Bool = false
    public static var tokenize: String = ""
    private static let regex_a: Regex = Regex("[àáâãäå]")
    private static let regex_e: Regex = Regex("[èéêë]")
    private static let regex_i: Regex = Regex("[ìíîï]")
    private static let regex_o: Regex = Regex("[òóôõöő]")
    private static let regex_u: Regex = Regex("[ùúûüű]")
    private static let regex_y: Regex = Regex("[ýŷÿ]")
    private static let regex_n: Regex = Regex("ñ")
    private static let regex_c: Regex = Regex("[çc]")
    private static let regex_s: Regex = Regex("ß")
    private static let regex_and: Regex = Regex(" & ")

    private static var pairs: Array<Any> = Array<Any>(
        [
            (regex_a, "a"),
            (regex_e, "e"),
            (regex_i, "i"),
            (regex_o, "o"),
            (regex_u, "u"),
            (regex_y, "y"),
            (regex_n, "n"),
            (regex_c, "k"),
            (regex_s, "s"),
            (regex_and, " and ")
        ]
    )

    protected static func encode(str: String): ArrayList<String> {
        return  Index.pipeline(
                str.toAsciiLower(),
                false,
                Index.regex_whitespace,
                false
                )
    }

}
