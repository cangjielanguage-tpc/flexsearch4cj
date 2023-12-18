/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexSearch4cj

from std import collection.*
from std import regex.*

public open class LangDefault {

    public static var rtl: Bool = false
    public static var tokenize: String = ""

    protected static func encode(str: String): ArrayList<String> {
        let res = Index.pipeline(
            ("" + str).toAsciiLower(),
            false,
            Index.regex_whitespace,
            false
        )
        return res
    }
}
