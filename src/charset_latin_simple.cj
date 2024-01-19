/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexSearch4cj

from std import collection.*
from std import regex.*
from std import format.*

public open class CharsetLatinSimple {
    private static let pairs: Array<(Regex, String)> = [
        (Regex("[àáâãäå]"), "a"),
        (Regex("[èéêë]"), "e"),
        (Regex("[ìíîï]"), "i"),
        (Regex("[òóôõöő]"), "o"),
        (Regex("[ùúûüű]"), "u"),
        (Regex("[ýŷÿ]"), "y"),
        (Regex("ñ"), "n"),
        (Regex("[çc]"), "k"),
        (Regex("ß"), "s"),
        (Regex(" & "), " and ")
    ]
    private static let pairStr: Array<(String, String)> = [
        ("à", "a"),
        ("á", "a"),
        ("â", "a"),
        ("ã", "a"),
        ("ä", "a"),
        ("å", "a"),
        ("è", "e"),
        ("é", "e"),
        ("ê", "e"),
        ("ë", "e"),
        ("ì", "i"),
        ("í", "i"),
        ("î", "i"),
        ("ï", "i"),
        ("ò", "o"),
        ("ó", "o"),
        ("ô", "o"),
        ("õ", "o"),
        ("ö", "o"),
        ("ő", "o"),
        ("ù", "u"),
        ("ú", "u"),
        ("û", "u"),
        ("ü", "u"),
        ("ű", "u"),
        ("ý", "y"),
        ("ŷ", "y"),
        ("ÿ", "y"),
        ("ñ", "n"),
        ("ç", "k"),
        ("c", "k"),
        ("ß", "s"),
        (" & ", " and ")
    ]

    protected static let rtl: Bool = false
    protected static let tokenize: String = ""

    /*
     * latin simple coding methods
     * @param str - type of String
     * @return return encoded collection
    */
    protected static func encode(str: String): ArrayList<String> {
        return pipeline(
            normalize(str).toAsciiLower(),
            None,
            regex_whitespace,
            false
        )
    }
}
