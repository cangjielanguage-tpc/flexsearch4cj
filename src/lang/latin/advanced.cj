/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package lang.latin

from std import collection.*
from std import regex.*
import flexsearch4cj.*

public class LangAdvanced {

    public let rtl: Bool = false
    public var tokenize: String = ""
    private let regex_ae: Regex = Regex("ae")
    private let regex_oe: Regex = Regex("oe")
    private let regex_sh: Regex = Regex("sh")
    private let regex_th: Regex = Regex("th")
    private let regex_ph: Regex = Regex("ph")
    private let regex_pf: Regex = Regex("pf")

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

    public func encode(str1: String, _skip_postprocessing: Bool): String {
        var res = str1
        if(!res.isEmpty()){
            var arr = LangBalance().encode(str1)
            res = String.join(arr, delimiter: " ")
            if(res.size > 2){
                res = Index.replace(res, pairs)
            }
            if(!_skip_postprocessing){
                if(res.size > 1){
                    res = Index.collapse(res)
                }
                if(!res.isEmpty()){
                    res = res.split(" ", removeEmpty: true).toString()
                }
            }
        }
        return res
    }
}
