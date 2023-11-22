/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package lang.latin

from std import collection.*
from std import regex.*
from std import format.*
import flexSearch4cj.*

public class LangSimple {
    public let rtl: Bool = false
    public var tokenize: String = ""
    private let regex_a: Regex = Regex("[àáâãäå]")
    private let regex_e: Regex = Regex("[èéêë]")
    private let regex_i: Regex = Regex("[ìíîï]")
    private let regex_o: Regex = Regex("[òóôõöő]")
    private let regex_u: Regex = Regex("[ùúûüű]")
    private let regex_y: Regex = Regex("[ýŷÿ]")
    private let regex_n: Regex = Regex("ñ")
    private let regex_c: Regex = Regex("[çc]")
    private let regex_s: Regex = Regex("ß")
    private let regex_and: Regex = Regex(" & ")

    private var pairs: Array<Any> = Array<Any>(
        [
            (regex_a, "a"),
            (regex_e, "e"),
            (regex_i, "i"),
            (regex_o, "o"),
            (regex_u, "u"),
            (regex_y, "y"),
            // (regex_n, "n"),
            (regex_c, "k"),
            // (regex_s, "s"),
            (regex_and, " and ")
        ]
    )

    public func encode(str: String): Array<String> {
        var opt: Any = Object()
        let ra = str.toRuneArray()
        for (i in 0..ra.size) {
            if (UInt32(ra[i]) < 0X000000 || UInt32(ra[i]) > 0X10FFFF) {
                opt = pairs
            } else {
                opt = false
            }
        }
        let res = Index.pipeline(
            Index.normalize(str).toAsciiLower(),
            opt,
            Index.regex_whitespace,
            false
        )
        return res
    }

}
