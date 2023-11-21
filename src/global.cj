/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexSearch4cj

public class Global {

    public static var globalLang: HashMap<String, Any> = HashMap<String, Any>()
    public static var globalCharset: HashMap<String, Any> = HashMap<String, Any>()

    public static func registerCharset(name: String, charset: Any): Unit {
        globalCharset.put(name, charset)
    }

    public static func registerLanguage(name: String, lang: Any): Unit {
        globalLang.put(name, lang)
    }
}
