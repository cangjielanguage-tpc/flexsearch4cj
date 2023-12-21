/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexSearch4cj

public class Global {
    public static var globalLang: HashMap<String, LanguageOptions> = HashMap<String, LanguageOptions>()
    public static let globalCharset: HashMap<String, CharsetName> = HashMap<String, CharsetName>(
        [
            ("latin:simple", CharsetName.Default),
            ("latin:simple", CharsetName.Simple),
            ("latin:balance", CharsetName.Balance),
            ("latin:advanced", CharsetName.Advanced),
            ("latin:extra", CharsetName.Extra),
            ("cjk:default", CharsetName.CjkDefaultS)
        ]
    )

    public static func registerCharset(name: String, charset: CharsetName): Unit {
        globalCharset.put(name, charset)
    }

    public static func registerLanguage(name: String, lang: LanguageOptions): Unit {
        globalLang.put(name, lang)
    }
}

public enum CharsetName {
    | Default
    | Simple
    | Balance
    | Advanced
    | Extra
    | CjkDefaultS
    | CyrDefaultS
    | AraDefaultS

    public func charset(): (String) -> ArrayList<String> {
        match (this) {
            case Default => LangLatinDefault.encode
            case Simple => LangLatinSimple.encode
            case Balance => LangLatinBalance.encode
            case Advanced => LangLatinAdvanced.encode
            case Extra => LangLatinExtra.encode
            case CjkDefaultS => LangCjkDefault.encode
            case CyrDefaultS => LangArabicDefault.encode
            case AraDefaultS => LangCyrillicDefault.encode
        }
    }

    public func tortl(): Bool {
        match (this) {
            case Default => LangLatinDefault.rtl
            case Simple => LangLatinSimple.rtl
            case Balance => LangLatinBalance.rtl
            case Advanced => LangLatinAdvanced.rtl
            case Extra => LangLatinExtra.rtl
            case CjkDefaultS => LangCjkDefault.rtl
            case CyrDefaultS => LangArabicDefault.rtl
            case AraDefaultS => LangCyrillicDefault.rtl
        }
    }

    public func totokenize(): String {
        match (this) {
            case Default => LangLatinDefault.tokenize
            case Simple => LangLatinSimple.tokenize
            case Balance => LangLatinBalance.tokenize
            case Advanced => LangLatinAdvanced.tokenize
            case Extra => LangLatinExtra.tokenize
            case CjkDefaultS => LangCjkDefault.tokenize
            case CyrDefaultS => LangArabicDefault.tokenize
            case AraDefaultS => LangCyrillicDefault.tokenize
        }
    }

    public func toString(): String {
        match (this) {
            case Default => "Default"
            case Simple => "Simple"
            case Balance => "Balance"
            case Advanced => "Advanced"
            case Extra => "Extra"
            case CjkDefaultS => "CjkDefaultS"
            case CyrDefaultS => "CyrDefaultS"
            case AraDefaultS => "AraDefaultS"
        }
    }
}
