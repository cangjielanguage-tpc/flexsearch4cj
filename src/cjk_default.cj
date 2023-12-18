/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexSearch4cj

from std import regex.*

public open class CjkDefault {
    
    public static var rtl: Bool = false
    public static var tokenize: String = "strict"
    public static let ec: CjkDefault = CjkDefault()
    public static let regex: Regex = Regex("[\\x00-\\x7F]+")

    protected static func encode(str: String): ArrayList<String> {
        let res = Index.pipeline(
                regex.matcher(str).replaceAll(""),
                false,
                "",
                false
        )
        return res
    }

}
