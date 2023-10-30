/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package lang.cyrillic

from std import collection.*
from std import regex.*
import flexsearch4cj.*

public class LangCyrillic {
    public let rtl: Bool = false

    public var tokenize: String = ""

    private let regex_c: Regex = Regex("[\\x00-\\x7F]+")
    private let split_c: Regex = Regex("\\s+")

    
    public func encode(str: String): String {
        let res = Index.pipeline(
            regex_c.matcher(str).replaceAll(" "),
            false,
            split_c,
            false
        )
        return (res as String).getOrThrow()
    }
}
