/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexSearch4cj

from std import regex.*

public open class CharsetCjkDefault {
    static let regex: Regex = Regex("[\\x00-\\x7F]+")

    public static let rtl: Bool = false
    public static let tokenize: String = "strict"
    
    /*
     * Cjk coding methods
     * @param str - type of String
     * @return return encoded collection
    */
    public static func encode(str: String): ArrayList<String> {
        let res: ArrayList<String> = pipeline(
            regex.matcher(str).replaceAll(""),
            None,
            Regex(""),
            false
        )
        return res
    }
}
