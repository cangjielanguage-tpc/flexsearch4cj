/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexSearch4cj

from std import regex.*

public open class LangCjkDefault {
    public static var rtl: Bool = false
    public static var tokenize: String = "strict"
    public static let ec: LangCjkDefault = LangCjkDefault()
    public static let regex: Regex = Regex("[\\x00-\\x7F]+")

    public static func encode(str: String): ArrayList<String> {
        let res = pipeline(
            regex.matcher(str).replaceAll(""),
            None,
            Regex(""),
            false
        )
        return res
    }
}
