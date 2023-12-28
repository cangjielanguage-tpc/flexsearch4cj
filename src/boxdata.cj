/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */
package flexSearch4cj

let EMPTY_STR = ""
public class Boxdata <: ToString {
    public var map: HashMap<String, Boxdata> = HashMap<String, Boxdata>()
    public var arr: ArrayList<Boxdata> = ArrayList<Boxdata>()
    public var str: String = EMPTY_STR
    var ismap = false
    var isarr = false
    var isstr = false

    /*
     * create box map
     */
    init() {
        this.map = HashMap<String, Boxdata>()
        this.ismap = true
    }
    /*
     * create box array
     */
    init(size: Int64, initElement: (Int64) -> Boxdata) {
        this.arr = ArrayList<Boxdata>(size, initElement)
        this.isarr = true
    }
    /*
     * create box string
     */
    init(str: String) {
        this.str = str
        this.isstr = true
    }
    /*
     * 移除arr[fromIndex..fromIndex+size]
     */
    func splice(fromIndex: Int64, size: Int64): ArrayList<Boxdata> {
        if (size <= 0) {
            return arr
        }
        if (fromIndex < 0) {
            var tmps = ArrayList<Boxdata>()
            if (arr.size > 0) {
                arr.remove(arr.size - 1)
                if (arr.size > 0) {
                    tmps.append(arr[arr.size - 1])
                }
            }
            return tmps
        }
        var maxlength: Int64
        if (fromIndex + size  >= arr.size) {
            maxlength = arr.size
        } else {
            maxlength = fromIndex + size 
        }
        let tmp = arr[fromIndex..maxlength].clone()
        for (_ in fromIndex..maxlength) {
            arr.remove(fromIndex)
        }
        tmp
    }
    /*
     * 获取BoxArr[index]
     */
    operator func [](index: Int64): Boxdata {
        return arr[index]
    }
    /*
     * 获取BoxMap.key
     */
    operator func [](key: String): Boxdata {
        return map[key]
    }
    /*
     * 判断BoxMap.key
     */
    func contains(key: String): Bool {
        map.contains(key)
    }
    /*
     * 获取默认BoxMap.key
     */
    func getOrDefault(key: String, defaultValue: () -> Boxdata): Boxdata {
        ismap = true
        match (map.get(key)) {
            case Some(v) => v
            case _ =>
                let v = defaultValue()
                map.put(key, v)
                v
        }
    }
    /*
     * 获取默认BoxMap[index]
     */
    func getOrDefault(index: Int64, defaultValue: () -> Boxdata): Boxdata {
        var i = arr.size
        while (i <= index) {
            arr.append(defaultValue())
            i++
        }
        isarr = true
        arr[index]
    }
    func append(v: Boxdata): Unit {
        isarr = true
        arr.append(v)
    }
    /*
     * 获取BoxString
     */
    func get(): String {
        return str
    }
    func isArr(): Bool {
        return isarr
    }

    public prop size: Int64 {
        get() {
            if (ismap) {
                return map.size
            }
            if (isarr) {
                return arr.size
            }
            return str.size
        }
    }

    public func remove(str: Int64): Unit {
        if (isarr) {
            arr.remove(str)
        }
    }

    public func remove(str: String): Unit {
        if (ismap) {
            map.remove(str)
        }
    }

    func indexOf(str: String): Int64 {
        if (this.isarr) {
            for (i in 0..arr.size) {
                if (str == arr[i].toString()) {
                    return i
                }
            }
        }
        return -1
    }

    public func toString(): String {
        if (ismap) {
            let str = this.map |> collection.map<(String, Boxdata), String> {kv => "\"${kv[0]}\":${kv[1]}"} |>
                collectString<String>(delimiter: ",")
            return "{${str}}"
        }
        if (isarr) {
            let str = arr |> collection.map<Boxdata, String> {data => data.toString()} |> collectString<String>(
                delimiter: ",")
            return "[${str}]"
        }
        return "${str}"
    }
}

class ArrayListindex {
    static func indexOf(str: String, arrs: ArrayList<String>): Int64 {
        for (i in 0..arrs.size) {
            if (str == arrs[i]) {
                return i
            }
        }
        return -1
    }
}
