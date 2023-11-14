/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package lang.arabic

import flexsearch4cj.*
from std import regex.*

public class ArabicDefault {
    
    public static let rtl: Bool = true
    public static let tokenize: String = ""
    public static let ec: ArabicDefault = ArabicDefault()
    public static let regex: Regex = Regex("[\\x00-\\x7F]+")
    public static let split: String = "\\s+"

    public func encode(str: String): String {
        let res =  Index.pipeline(
                regex.matcher(str).replaceAll(" "),
                false,
                split,
                false
        )
        return (res as String).getOrThrow()
    }

}
