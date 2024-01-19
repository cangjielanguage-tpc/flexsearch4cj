/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexSearch4cj

from std import collection.*
from std import regex.*

public open class CharsetLatinBalance {
    private static let regex_strip: Regex = Regex("[^a-z0-9]+")
    private static var soundex: HashMap<String, String> = HashMap<String, String>(
        [
            ("b", "p"),
            ("v", "f"),
            ("w", "f"),
            ("z", "s"),
            ("x", "s"),
            ("ß", "s"),
            ("d", "t"),
            ("n", "m"),
            ("c", "k"),
            ("g", "k"),
            ("j", "k"),
            ("q", "k"),
            ("i", "e"),
            ("y", "e"),
            ("u", "o")
        ]
    )

    protected static let rtl: Bool = false
    protected static let tokenize: String = ""

    /*
     * latin balance coding methods
     * @param string - type of String
     * @return return encoded collection
    */
    protected static func encode(string: String): ArrayList<String> {
        let result: ArrayList<String> = ArrayList<String>()
        let str: String = CharsetLatinSimple.encode(string) |> collectString<String>(delimiter: " ")
        if (str.size > 0) {
            let words: Array<String> = regex_strip.matcher(str).split()
            for (word in words where word.size > 0) {
                if (ThreadLocalFilter.get()?.contains(word) ?? false) {
                    continue
                }
                let wordRunes: Array<Char> = word.toRuneArray()
                var tmp: String = wordRunes[0].toString()
                var code: String = soundex.get(tmp) ?? tmp
                var previous: String = code
                for (rune in wordRunes[1..]) {
                    tmp = rune.toString()
                    let current: String = soundex.get(tmp) ?? tmp
                    if (current != previous) {
                        code += current
                        previous = current
                    }
                }
                result.append(code)
            }
        }
        return result
    }
}
