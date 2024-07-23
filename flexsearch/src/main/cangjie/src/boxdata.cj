/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2024. All rights reserved.
 */

package flexsearch
import std.collection.*
let EMPTY_STR: String = ""
enum myBox {
    MAP(HashMap<String, Boxdata>) |
    ARR(ArrayList<Boxdata>)|
    STR(String)
}
class Boxdata <: ToString {
    var my: myBox
    prop map: HashMap<String, Boxdata> {
        get() {
            match (this.my) {
                case MAP(a) => a
                case _ => HashMap<String, Boxdata>()
            }
        }
    }
    mut prop arr: ArrayList<Boxdata> {
        get() {
            match (this.my) {
                case ARR(a) => a
                case _ => ArrayList<Boxdata>()
            }
        }
        set(value) {
            match (this.my) {
                case ARR(_) => this.my = ARR(value)
                case _ => throw Exception()
            }
        }
    }

    /*
     * create box map
     */
    init() {
        this.my = MAP(HashMap<String, Boxdata>())
    }

    /*
     * create box array
     */
    init(size: Int64, initElement: (Int64) -> Boxdata) {
        this.my = ARR(ArrayList<Boxdata>(size, initElement))
    }

    /*
     * create box string
     */
    init(str: String) {
        this.my = STR(str)
    }

    /*
     * remove arr[fromIndex..fromIndex+size]
     */
    func splice(fromIndex: Int64, size: Int64): ArrayList<Boxdata> {
        var arr: ArrayList<Boxdata> = match (this.my) {
                case ARR(a) => a
                case _ => ArrayList<Boxdata>()
            }
        if (size <= 0) {
            return arr
        }
        if (fromIndex < 0) {
            var tmps: ArrayList<Boxdata> = ArrayList<Boxdata>()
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
        let tmp: ArrayList<Boxdata> = arr[fromIndex..maxlength].clone()
        for (_ in fromIndex..maxlength) {
            arr.remove(fromIndex)
        }
        tmp
    }

    /*
     * get BoxArr[index]
     */
    operator func [](index: Int64): Boxdata {
        // return arr[index]
        return match (this.my) {
            case ARR(arr) => arr[index] 
            case _ => throw Exception()
        }
    }

    /*
     * get BoxMap.key
     */
    operator func [](key: String): Boxdata {
        return match (this.my) {
            case MAP(v) => v[key] 
            case _ => throw Exception()
        }
    }

    /*
     * judgment BoxMap.key
     */
    func contains(key: String): Bool {
        return match (this.my) {
            case MAP(v) => v.contains(key)
            case _ => false
        }
    }

    /*
     * get Default BoxMap.key
     */
    func getOrDefault(key: String, defaultValue: () -> Boxdata): Boxdata {
        let map: HashMap<String, Boxdata> = match (this.my) {
            case MAP(map) => 
                map
            case _ => 
                let temp = HashMap<String, Boxdata>()
                this.my = MAP(temp)
                temp
        }
        match (map.get(key)) {
            case Some(v) => v
            case _ =>
                let v = defaultValue()
                map.put(key, v)
                v
        }
    }
    /*
     * get Default BoxMap[index]
     */
    func getOrDefault(index: Int64, defaultValue: () -> Boxdata): Boxdata {
        let arr: ArrayList<Boxdata> = match (this.my) {
            case ARR(v) => v
            case _ => 
                let temp = ArrayList<Boxdata>()
                this.my = ARR(temp)
                temp
        }
        var i: Int64 = arr.size
        while (i <= index) {
            arr.append(defaultValue())
            i++
        }
        arr[index]
    }

    func append(v: Boxdata): Unit {
        let arr: ArrayList<Boxdata> = match (this.my) {
            case ARR(v) => v
            case _ => 
                let temp = ArrayList<Boxdata>()
                this.my = ARR(temp)
                temp
        }
        arr.append(v)
    }

    func getKeys(key: String): Boxdata {
        return match (this.my) {
            case MAP(v) => 
                if(v.contains(key)) {
                    return v[key] 
                }
                return Boxdata("") 
            case _ => return Boxdata("")
        }
    }
    /*
     * get BoxString
     */
    func get(): String {
        return match (this.my) {
            case STR(arr) => arr
            case _ => ""
        }
    }

    func isArr(): Bool {
        return match (this.my) {
            case ARR(_) => true
            case _ => false
        }
    }

    prop size: Int64 {
        get() {
            return match (this.my) {
                case ARR(v) => v.size
                case MAP(v) => v.size
                case STR(v) => v.size
            }
        }
    }

    /*
     * remove the element of index from boxdata.arr
     * @param str - Type of Int64
     */
    func remove(str: Int64): Unit {
        match (this.my) {
            case ARR(v) => v.remove(str)
            case _ => ()
        }
    }

    /*
     * remove the element of str from boxdata.map
     * @param str - Type of String
     */
    func remove(str: String): Unit {
        match (this.my) {
            case MAP(v) => v.remove(str)
            case _ => ()
        }
    }

    func indexOf(str: String): Int64 {
        match (this.my) {
            case ARR(arr) => 
                for (i in 0..arr.size) {
                    if (str == arr[i].toString()) {
                        return i
                    }
                }
            case _ => ()
        }
        return -1
    }

    /*
     * boxdata's toString method
     * @return string
    */
    public func toString(): String {
        match (this.my) {
            case MAP(map) => 
                var buffer = ArrayList<String>()
                for ((k,v) in map) {
                    buffer.append("\"${k}\":${v}")
                }
                let str: String = collectString<String>(delimiter:",")(buffer)
                return "{${str}}"
            case ARR(arr) => 
                var buffer = ArrayList<String>()
                for (data in arr) {
                    buffer.append(data.toString())
                }
                let str: String = collectString<String>(delimiter:",")(buffer)
                return "[${str}]"
            case STR(str) => return str
        }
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
