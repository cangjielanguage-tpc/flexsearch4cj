/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexSearch4cj

from std import collection.*
from std import regex.*

public class LangAdvanced {

    public static var rtl: Bool = false
    public static var tokenize: String = ""
    private static let regex_ae: Regex = Regex("ae")
    private static let regex_oe: Regex = Regex("oe")
    private static let regex_sh: Regex = Regex("sh")
    private static let regex_th: Regex = Regex("th")
    private static let regex_ph: Regex = Regex("ph")
    private static let regex_pf: Regex = Regex("pf")

    private var pairs: Array<Any> = Array<Any>([
        (regex_ae, "a"),
        (regex_oe, "o"),
        (regex_sh, "s"),
        (regex_th, "t"),
        (regex_ph, "f"),
        (regex_pf, "f"),
        (Regex("(?![aeo])h(?![aeo])"), ""),
        (Regex("(?!^[aeo])h(?!^[aeo])"), "")
    ])

    private static var pairs1: ArrayList<Regex> = ArrayList<Regex>([
        (regex_ae),
        (regex_oe),
        (regex_sh),
        (regex_th),
        (regex_ph),
        (regex_pf),
        (Regex("(?![aeo])h(?![aeo])")),
        (Regex("(?!^[aeo])h(?!^[aeo])"))
    ])

    private static var pairs2: ArrayList<String> = ArrayList<String>([
        ("a"),
        ("o"),
        ("s"),
        ("t"),
        ("f"),
        ("f"),
        (""),
        ("")
    ])

    public static func encode(str1: String, _skip_postprocessing: Bool): ArrayList<String> {
        var res = str1
        var result: ArrayList<String> = ArrayList<String>()
        if(!res.isEmpty()){
            var arr = LangBalance.encode(str1)
            res = String.join(arr.toArray(), delimiter: " ")
            result = ArrayList<String>(res)
            if(res.size > 2){
                res = Index.replace(res, pairs1, pairs2)
                result = ArrayList<String>(res)
            }
            if(!_skip_postprocessing){
                if(res.size > 1){
                    res = Index.collapse(res)
                    result = ArrayList<String>(res)
                }
                if(!res.isEmpty()){
                    result = ArrayList<String>(res.split(" ", removeEmpty: true))
                }
            }
        }
        return result
    }
}
