/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2024. All rights reserved.
 */

package flexsearch

import std.regex.*
import std.collection.*
class CharsetCjkDefault {
    static let regex: Regex = Regex("[\\x00-\\x7F]+")

    protected static let rtl: Bool = false
    protected static let tokenize: String = "strict"
    
    /*
     * Cjk coding methods
     * @param str - type of String
     * @return return encoded collection
    */
    protected static func encode(str: String): ArrayList<String> {
        let res: ArrayList<String> = pipeline(
            regex.matcher(str).replaceAll(""),
            None,
            Regex(""),
            false
        )
        return res
    }
}
