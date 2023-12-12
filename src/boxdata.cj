/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexSearch4cj


let EMPTY_STR = ""
public class Boxdata <: ToString {
    public var map: HashMap<String, Boxdata> =  HashMap<String, Boxdata>()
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
     * 获取arr[range]
     */
    operator func [](range: Range<Int64>): ArrayList<Boxdata> {
        arr[range]
    }
    /*
     * 移除arr[fromIndex..fromIndex+size]
     */
    func splice(fromIndex: Int64, size: Int64): ArrayList<Boxdata> {
        var maxlength: Int64
        if(fromIndex + size+1 >arr.size) {
            maxlength = arr.size
        } else {
            maxlength = fromIndex + size+1
        }
        let tmp = arr[fromIndex..maxlength].clone()
        for(i in fromIndex..maxlength){
            arr.remove(i)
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
     * 设置BoxArr[index]
     */
    operator func [](index: Int64, value!: Boxdata): Unit {
        arr[index] = value
    }
    /*
     * 获取BoxMap.key
     */
    operator func [](key: String): Boxdata {
        return map[key]
    }
    /*
     * 设置BoxMap.key
     */
    operator func [](key: String, value!: Boxdata): Unit {
        map[key] = value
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
    func isMap(): Bool {
        return ismap
    }
    func isArr(): Bool {
        return isarr
    }
    public func toString(): String {
        if (ismap) {
            return map.toString()
        }
        if (isarr) {
            return arr.toString()
        }
        return str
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

    public func getsize(): Int64 {
        if (ismap) {
            return map.size
        }
        if (isarr) {
            return arr.size
        }
        return 0
    }
}
class ArrayListindex{

    static func indexOf(str: String, arrs: ArrayList<String>): Int64{
        for (i in 0..arrs.size) {
            if(str == arrs[i]) {
                println(i)
                return i
            }
        }
        return -1
    }

    static func splice(arr: ArrayList<String>, fromIndex: Int64, size: Int64): ArrayList<String> {
        var maxlength: Int64
        if(fromIndex + size+1 >arr.size) {
            maxlength = arr.size
        } else {
            maxlength = fromIndex + size+1
        }
        let tmp = arr[fromIndex..maxlength].clone()
        for(i in fromIndex..maxlength){
            arr.remove(i)
        }
        tmp
    }
}
