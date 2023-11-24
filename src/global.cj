/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexSearch4cj

public class Global {

    public static var globalLang: HashMap<String, String> = HashMap<String, String>()
    public static var globalCharset: HashMap<String, CharsetName> = HashMap<String, CharsetName>()

    public static func registerCharset(name: String, charset: CharsetName): Unit {
        globalCharset.put(name, charset)
    }

    public static func registerLanguage(name: String, lang: String): Unit {
        globalLang.put(name, lang)
    }
}

public class CharsetName {
    public static let latinDefault: LangDefault = LangDefault()
    public static let latinSimple: LangSimple = LangSimple()
    public static let latinBalance: LangBalance = LangBalance()
    public static let latinAdvanced: LangAdvanced = LangAdvanced()
    public static let latinExtra: LangExtra = LangExtra()
    public static let cjk_default: CjkDefault = CjkDefault()
}

