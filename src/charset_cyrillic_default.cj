/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexSearch4cj

from std import collection.*
from std import regex.*

public open class CharsetCyrillicDefault {
    static let regex: Regex = Regex("[\\x00-\\x7F]+")
    static let split: Regex = Regex("\\s+")

    protected static let rtl: Bool = false
    protected static let tokenize: String = ""

    /*
     * Cryillic coding methods
     * @param str - type of String
     * @return return encoded collection
    */
    protected static func encode(str: String): ArrayList<String> {
        let res: ArrayList<String> = pipeline(
            regex.matcher(str).replaceAll(" "),
            None,
            split,
            false
        )
        return res
    }
}
