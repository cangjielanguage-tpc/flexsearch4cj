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

    public static var rtl: Bool = false
    public static var tokenize: String = ""
    public static func encode(string: String): ArrayList<String> {
        let result: ArrayList<String> = ArrayList<String>()
        var str: String = CharsetLatinSimple.encode(string) |> collectString<String>(delimiter: " ")
        if (str.size > 0) {
            var words: Array<String> = regex_strip.matcher(str).split()
            for (word in words where word.size > 0) {
                if (ThreadLocalFilter.get()?.contains(word) ?? false) {
                    continue
                }
                let wordRunes = word.toRuneArray()
                var tmp: String = wordRunes[0].toString()
                var code = soundex.get(tmp) ?? tmp
                var previous = code
                for (rune in wordRunes[1..]) {
                    tmp = rune.toString()
                    let current = soundex.get(tmp) ?? tmp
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
