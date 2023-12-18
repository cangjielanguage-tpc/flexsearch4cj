/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexSearch4cj
public class Global {

    public static var globalLang: HashMap<String, String> = HashMap<String, String>()
    public static let globalCharset: HashMap<String, CharsetName> = HashMap<String, CharsetName>([

        ("latin:simple", CharsetName.Default),
        ("latin:simple", CharsetName.Simple),
        ("latin:balance", CharsetName.Balance),
        ("latin:advanced", CharsetName.Advanced),
        ("latin:extra", CharsetName.Extra),
        ("cjk:default", CharsetName.CjkDefaultS)
    
    ])

    public static func registerCharset(name: String, charset: CharsetName): Unit {
        globalCharset.put(name, charset)
    }

    public static func registerLanguage(name: String, lang: String): Unit {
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

    public func charset(): (String)->ArrayList<String> {
        match (this) {
            case Default => LangDefault.encode
            case Simple   => LangSimple.encode
            case Balance => LangBalance.encode
            case Advanced  => LangAdvanced.encode
            case Extra => LangExtra.encode
            case CjkDefaultS  => CjkDefault.encode
            case CyrDefaultS  => ArabicDefault.encode
            case AraDefaultS  => LangCyrillic.encode
        }
    }

    public func tortl(): Bool {
        match (this) {
            case Default => LangDefault.rtl
            case Simple   => LangSimple.rtl
            case Balance => LangBalance.rtl
            case Advanced  => LangAdvanced.rtl
            case Extra => LangExtra.rtl
            case CjkDefaultS  => CjkDefault.rtl
            case CyrDefaultS  => ArabicDefault.rtl
            case AraDefaultS  => LangCyrillic.rtl
        }
    }

    public func totokenize(): String {
        match (this) {
            case Default => LangDefault.tokenize
            case Simple   => LangSimple.tokenize
            case Balance => LangBalance.tokenize
            case Advanced  => LangAdvanced.tokenize
            case Extra => LangExtra.tokenize
            case CjkDefaultS  => CjkDefault.tokenize
            case CyrDefaultS  => ArabicDefault.tokenize
            case AraDefaultS  => LangCyrillic.tokenize
        }
    }

    public func toString(): String {
        match (this) {
            case Default => "Default"
            case Simple   => "Simple"
            case Balance => "Balance"
            case Advanced  => "Advanced"
            case Extra => "Extra"
            case CjkDefaultS  => "CjkDefaultS"
            case CyrDefaultS  => "CyrDefaultS"
            case AraDefaultS  => "AraDefaultS"
        }
    }
}


