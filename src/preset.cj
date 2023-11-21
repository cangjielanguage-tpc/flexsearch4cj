/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexSearch4cj

public class Preset {

    public static let memory: HashMap<String, Any> = HashMap<String, Any>([
        ("charset", "latin:extra"),
        ("resolution", 3),
        ("minlength", 4),
        ("fastupdate", false)
    ])

    private static var context: HashMap<String, Any> = HashMap<String, Any>([
        ("depth", 2),
        ("resolution", 1)
    ])

    public static let performance: HashMap<String, Any> = HashMap<String, Any>([
        ("resolution", 3),
        ("minlength", 3),
        ("optimize", false),
        ("fastupdate", false),
        ("context", context)
    ])

    public static let matchs: HashMap<String, Any> = HashMap<String, Any>([
        ("charset", "latin:extra"),
        ("tokenize", "reverse")
    ])

    private static var context2: HashMap<String, Any> = HashMap<String, Any>([
        ("depth", 3),
        ("resolution", 9)
    ])

    public static let score: HashMap<String, Any> = HashMap<String, Any>([
        ("charset", "latin:advanced"),
        ("resolution", 20),
        ("minlength", 3),
        ("context", context2)
    ])

    public static let preset: HashMap<String, Any> = HashMap<String, Any>([
        ("memory", memory),
        ("performance", performance),
        ("match", matchs),
        ("score", score)
    ])

    public static func apply_preset(options: Any): HashMap<String, Any> {
        var opt = options
        if (opt is String) {
            match (preset.get((opt as String).getOrThrow())) {
                case Some(v) => opt = v
                case None => ()
            }
        } else {
            if (opt is HashMap<String, Any>) {
                var presetName: ?Any = (opt as HashMap<String, Any>).getOrThrow().get("preset")
                if (presetName.isSome()) {
                    var newOptions: HashMap<String, Any> = HashMap<String, Any>()
                    newOptions.putAll((preset.get((presetName as String).getOrThrow()).getOrThrow() as HashMap<String, Any>).getOrThrow())
                    newOptions.putAll((opt as HashMap<String, Any>).getOrThrow())
                    opt = newOptions
                }
            }
        }
        return (opt as HashMap<String, Any>).getOrThrow()
    }
}
