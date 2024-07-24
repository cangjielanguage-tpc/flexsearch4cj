/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2024. All rights reserved.
 */

package flexsearch

import std.regex.*
import std.collection.*
class CharsetArabicDefault {
    static let regex: Regex = Regex("[\\x00-\\x7F]+")
    static let split: String = "\\s+"

    protected static let rtl: Bool = true
    protected static let tokenize: String = ""

    /*
     * Arabic coding methods
     * @param str - type of String
     * @return return encoded collection
    */
    protected static func encode(str: String): ArrayList<String> {
        let res: ArrayList<String> = pipeline(
            regex.matcher(str).replaceAll(" "),
            None,
            Regex(split),
            false
        )
        return res
    }
}
