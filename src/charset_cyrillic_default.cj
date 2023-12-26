/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexSearch4cj

from std import collection.*
from std import regex.*

public open class CharsetCyrillicDefault {
    static let regex: Regex = Regex("[\\x00-\\x7F]+")
    static let split: Regex = Regex("\\s+")

    public static var rtl: Bool = false
    public static var tokenize: String = ""
    public static func encode(str: String): ArrayList<String> {
        let res = pipeline(
            regex.matcher(str).replaceAll(" "),
            None,
            split,
            false
        )
        return res
    }
}
