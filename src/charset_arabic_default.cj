/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexSearch4cj

from std import regex.*

public open class CharsetArabicDefault {
    static let regex: Regex = Regex("[\\x00-\\x7F]+")
    static let split: String = "\\s+"

    public static var rtl: Bool = true
    public static var tokenize: String = ""
    public static func encode(str: String): ArrayList<String> {
        let res = pipeline(
            regex.matcher(str).replaceAll(" "),
            None,
            Regex(split),
            false
        )
        return res
    }
}
