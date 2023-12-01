/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexSearch4cj

from std import collection.*
from encoding import json.*

public class Common {

    public static func parseOption(value: ?Bool, default_value: Bool): Bool {
        if (let Some(v) <- value) {
            return v
        } else {
            return default_value
        }
    }

    public static func createObjectArray(count: Int64): ArrayList<JsonObject> {
        var arr: ArrayList<JsonObject> = ArrayList<JsonObject>(count)
        for (i in 0..count) {
            arr.insert(i,createObject())
        }
        return arr
    }

    public static func createArrays(count: Int64): ArrayList<ArrayList<JsonObject>> {
        var arr: ArrayList<ArrayList<JsonObject>> = ArrayList<ArrayList<JsonObject>>(count)
        for (i in 0..count) {
            arr.insert(i,ArrayList<JsonObject>())
        }
        return arr
    }

    public static func createObject(): JsonObject {
        return JsonObject()
    }

    public static func concat(arrays: ArrayList<ArrayList<String>>): ArrayList<String> {
        var length: Int64 = 0
        var pos: Int64 = 0
        for (a in arrays) {
            length += a.size
        }
        var result: ArrayList<String> = ArrayList<String>(length)
        for (a in arrays) {
            a.toArray().copyTo(result.toArray(), 0, pos, a.size)
            pos += a.size
        }
        return result
    }

    public static func sortByLengthDown(a: ArrayList<String>, b: ArrayList<String>): Int64 {
        return b.size - a.size
    }
}
