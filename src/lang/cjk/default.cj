/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package lang.cjk

import flexsearch4cj.*
from std import regex.*

public class CjkDefault {
    
    public static let rtl: Bool = false
    public static let tokenize: String = "strict"
    public static let ec: CjkDefault = CjkDefault()
    public static let regex: Regex = Regex("[\\x00-\\x7F]+")

    public func encode(str: String): String {
        let res = Index.pipeline(
                regex.matcher(str).replaceAll(""),
                false,
                "",
                false
        )
        return (res as String).getOrThrow()
    }

}
