/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexSearch4cj

from std import collection.*
from std import regex.*

public open class CharsetLatinDefault {
    protected static var rtl: Bool = false
    protected static var tokenize: String = ""

    /*
     * latin default coding methods
     * @param str - type of String
     * @return return encoded collection
    */
    protected static func encode(str: String): ArrayList<String> {
        let res: ArrayList<String> = pipeline(
            str.toAsciiLower(),
            None,
            regex_whitespace,
            false
        )
        return res
    }
}
