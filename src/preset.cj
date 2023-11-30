/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexSearch4cj

from encoding import json.*

public class Preset {

    public static let source: JsonObject = JsonValue.fromStr(##"{

    "memory": {
        "charset": "latin:extra",
        "resolution": 3,
        "minlength": 4,
        "fastupdate": false
    },

    "performance": {
        "resolution": 3,
        "minlength": 3,
        "optimize": false,
        "context": {
            "depth": 2,
            "resolution": 1
        }
    },

    "match": {
        "charset": "latin:extra",
        "tokenize": "reverse"
    },

    "score": {
        "charset": "latin:advanced",
        "resolution": 20,
        "minlength": 3,
        "context": {
            "depth": 3,
            "resolution": 9
        }
    },

    "default": {
	}
}"##).asObject()

    public static func applyPreset(options: String): JsonValue {
        return source[options]
    }

    public static func applyPreset(options: JsonValue): JsonValue {
        let opt: ?JsonValue = options.asObject().get("preset")
        match (opt) {
            case Some(_) =>
                source.put("preset", options)
                return source
            case None =>
                return options
        }
    }
}
