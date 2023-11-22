/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package lang.latin
from std import collection.*
from std import regex.*
import flexSearch4cj.*

public class LangDefault {

    public let rtl: Bool = false
    public var tokenize: String = ""

    public func encode(str: String): Array<String> {
        let res = Index.pipeline(
            ("" + str).toAsciiLower(),
            false,
            Index.regex_whitespace,
            false
        )
        return res
    }
}
