/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexSearch4cj

from std import collection.*

public class LangDE <: LanguageOptions {
    static let _filter: ArrayList<String> = ArrayList([
        "aber",
        "als",
        "am",
        "an",
        "auch",
        "auf",
        "aus",
        "bei",
        "bin",
        "bis",
        "bist",
        "da",
        "dadurch",
        "daher",
        "darum",
        "das",
        "daß",
        "dass",
        "dein",
        "deine",
        "dem",
        "den",
        "der",
        "des",
        "dessen",
        "deshalb",
        "die",
        "dies",
        "dieser",
        "dieses",
        "doch",
        "dort",
        "du",
        "durch",
        "ein",
        "eine",
        "einem",
        "einen",
        "einer",
        "eines",
        "er",
        "es",
        "euer",
        "eure",
        "für",
        "hatte",
        "hatten",
        "hattest",
        "hattet",
        "hier",
        "hinter",
        "ich",
        "ihr",
        "ihre",
        "im",
        "in",
        "ist",
        "ja",
        "jede",
        "jedem",
        "jeden",
        "jeder",
        "jedes",
        "jener",
        "jenes",
        "jetzt",
        "kann",
        "kannst",
        "können",
        "könnt",
        "machen",
        "mein",
        "meine",
        "mit",
        "muß",
        "mußt",
        "musst",
        "müssen",
        "müßt",
        "nach",
        "nachdem",
        "nein",
        "nicht",
        "nun",
        "oder",
        "seid",
        "sein",
        "seine",
        "sich",
        "sie",
        "sind",
        "soll",
        "sollen",
        "sollst",
        "sollt",
        "sonst",
        "soweit",
        "sowie",
        "und",
        "unser",
        "unsere",
        "unter",
        "vom",
        "von",
        "vor",
        "wann",
        "warum",
        "was",
        "weiter",
        "weitere",
        "wenn",
        "wer",
        "werde",
        "werden",
        "werdet",
        "weshalb",
        "wie",
        "wieder",
        "wieso",
        "wir",
        "wird",
        "wirst",
        "wo",
        "woher",
        "wohin",
        "zu",
        "zum",
        "zur",
        "über"
    ])

    static let _stemmer: HashMap<String, String> = HashMap<String, String>(
        [
            ("niss", ""),
            ("isch", ""),
            ("lich", ""),
            ("heit", ""),
            ("keit", ""),
            ("ell", ""),
            ("bar", ""),
            ("end", ""),
            ("ung", ""),
            ("est", ""),
            ("ern", ""),
            ("em", ""),
            ("er", ""),
            ("en", ""),
            ("es", ""),
            ("st", ""),
            ("ig", ""),
            ("ik", ""),
            ("e", ""),
            ("s", "")
        ]
    )

    static let _matcher: HashMap<String, String> = HashMap()

    public prop stemmer: HashMap<String, String> {
        get() {
            _stemmer
        }
    }
    public prop filter: ArrayList<String> {
        get() {
            _filter
        }
    }
    public prop matcher: HashMap<String, String> {
        get() {
            _matcher
        }
    }
}
