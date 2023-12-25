/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexSearch4cj

public class Global {
    public static let globalLang: HashMap<String, LanguageOptions> = HashMap<String, LanguageOptions>()
    public static let globalCharset: HashMap<String, CharsetOptions> = HashMap<String, CharsetOptions>(
        [
            ("latin:default", CharsetOptions.Default),
            ("latin:simple", CharsetOptions.Simple),
            ("latin:balance", CharsetOptions.Balance),
            ("latin:advanced", CharsetOptions.Advanced),
            ("latin:extra", CharsetOptions.Extra),
            ("cjk:default", CharsetOptions.CjkDefault)
        ]
    )

    public static func registerCharset(name: String, charset: CharsetOptions): Unit {
        globalCharset.put(name, charset)
    }

    public static func registerLanguage(name: String, lang: LanguageOptions): Unit {
        globalLang.put(name, lang)
    }
}
