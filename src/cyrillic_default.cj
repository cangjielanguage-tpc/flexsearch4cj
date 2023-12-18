/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexSearch4cj

from std import collection.*
from std import regex.*

public open class LangCyrillic {
    public static var rtl: Bool = false

    public static var tokenize: String = ""

    private static let regex_c: Regex = Regex("[\\x00-\\x7F]+")
    private static let split_c: Regex = Regex("\\s+")

    
    protected static func encode(str: String): ArrayList<String> {
        let res = Index.pipeline(
            regex_c.matcher(str).replaceAll(" "),
            false,
            split_c,
            false
        )
        return res
    }
}
