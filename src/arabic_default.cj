/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexSearch4cj

from std import regex.*

public open class ArabicDefault {
    
    public static var rtl: Bool = true
    public static var tokenize: String = ""
    public static let ec: ArabicDefault = ArabicDefault()
    public static let regex: Regex = Regex("[\\x00-\\x7F]+")
    public static let split: String = "\\s+"

    protected static func encode(str: String): ArrayList<String> {
        let res =  Index.pipeline(
                regex.matcher(str).replaceAll(" "),
                false,
                split,
                false
        )
        return res
    }

}
