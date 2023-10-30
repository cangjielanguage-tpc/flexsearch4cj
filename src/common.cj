/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexsearch4cj

from std import collection.*

public class Common {

    public static func parse_option(value: ?Any, default_value: Bool): Any {
        if (let Some(v) <- value) {
            return v
        } else {
            return default_value
        }
    }

    public static func create_object_array(count: Int64): Array<Any> {
        var a: Array<Any> = Array<Any>(count, item: unsafe { zeroValue<Any>() })
        for (i in 0..count) {
            a[i] = create_object()
        }
        return a
    }

    public static func create_arrays(count: Int64): Array<Array<Any>> {
        var a: Array<Array<Any>> = Array<Array<Any>>(count, item: unsafe { zeroValue<Array<Any>>() })
        for (i in 0..count) {
            a[i] = Array<Any>()
        }
        return a
    }

    // 需要反射，TODO..
    public static func get_keys(_: Any): Array<String> {
        return Array<String>()
    }

    public static func create_object(): Any {
        return Object()
    }

    public static func concat(arrays: Array<Array<String>>): Array<String> {
        var length: Int64 = 0
        var pos: Int64 = 0
        for (a in arrays) {
            length += a.size
        }
        var result: Array<String> = Array<String>(length, item: unsafe { zeroValue<String>() })
        for (a in arrays) {
            a.copyTo(result, 0, pos, a.size)
            pos += a.size
        }
        return result
    }

    public static func sort_by_length_down(a: Array<Any>, b: Array<Any>): Int64 {
        return b.size - a.size
    }

    public static func is_array(val: Any): Bool {
        return val is Array<Any>
    }

    public static func is_string(val: Any): Bool {
        return val is String
    }

    public static func is_object(val: Any): Bool {
        return val is Object
    }

    // TODO.. 本意是判断是否是 函数类型
    public static func is_function(val: Any): Bool {
        return val is Any
    }

}
