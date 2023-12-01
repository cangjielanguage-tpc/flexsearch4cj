/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexSearch4cj

public class Intersect {

    public static func intersectUnion(mandatory: ArrayList<String>, arrays: ArrayList<ArrayList<ArrayList<String>>>): ArrayList<String> {
        var check: HashMap<String, Int64> = HashMap<String, Int64>()
        var union: HashMap<String, Int64> = HashMap<String, Int64>()
        var result: ArrayList<String> = ArrayList<String>()
        for (x in 0..mandatory.size) {
            check[mandatory[x]] = 1
        }
        var len: Int64
        for (y in 0..arrays.size) {
            var arr: ArrayList<ArrayList<String>> = arrays[y]
            for (z in 0..arr.size) {
                var id: String = arr[y].toString()
                if (check.contains(id)) {
                    if (!union.contains(id)) {
                        union.put(id, 1)
                        result.insert(result.size, id)
                    }
                }
            }
        }
        return result
    }

    public static func intersect(arrays: ArrayList<ArrayList<ArrayList<String>>>, limit: Int64, offset: Int64, suggest!: Bool = false): ArrayList<String> {
        let length: Int64 = arrays.size
        var off = offset
        var result: ArrayList<String> =  ArrayList<String>()
        var check: ?HashMap<String, Int64> = None
        var check_suggest: ?HashMap<String, Int64> = None
        var suggestList: ?ArrayList<ArrayList<String>> = None
        var size = 0
        if (suggest) {
            check_suggest = HashMap<String, Int64>()
            suggestList = ArrayList<ArrayList<String>>()
        }
        var x = length - 1
        while (x >= 0) {
            var word_arr: ArrayList<ArrayList<String>> = arrays.get(x).getOrThrow()
            let word_arr_len: Int64 = word_arr.size
            var check_new: HashMap<String, Int64> = HashMap<String, Int64>()
            var found: Bool
            if (check.isNone()) {
                found = true
            } else {
                found = false
            }
            for (y in 0..word_arr_len) {
                var arr: ArrayList<String> = word_arr.get(y).getOrThrow()
                let arr_len: Int64 = arr.size
                if (arr_len > 0) {
                    var check_idx: Int64
                    var id: String
                    for (z in 0..arr_len) {
                        id = arr.get(z).getOrThrow()
                        if (check.isSome()) {
                            if (check.getOrThrow().contains(id)) {
                                if (x == 0) {
                                    if (off > 0) {
                                        off--
                                    } else {
                                        result.append(id)
                                        size++
                                        if (size == limit) {
                                            return result
                                        }
                                    }
                                }
                                if (x > 0 || suggest) {
                                    check_new.put(id, 1)
                                }
                                found = true
                            }
                            if (suggest) {
                                if (check_suggest.getOrThrow().contains(id)) {
                                    check_idx = check_suggest.getOrThrow().get(id).getOrThrow()
                                } else {
                                    check_idx = 0
                                }
                                check_idx = check_idx + 1
                                check_suggest.getOrThrow().put(id, check_idx)
                                if (check_idx < length) {
                                    var tmp: ?ArrayList<String> = suggestList.getOrThrow().get(check_idx - 2)
                                    if (tmp.isNone()) {
                                        tmp = ArrayList<String>()
                                        suggestList.getOrThrow().set(check_idx - 2, tmp.getOrThrow())
                                    }
                                    tmp.getOrThrow().append(id)
                                }
                            }
                        } else {
                            check_new.put(id, 1)
                        }
                    }
                }
            }
            if (suggest) {
                if (check.isNone()) {
                    check_suggest = check_new
                }
            } else if (!found) {
                return result
            }
            check = check_new
            x--
        }
        if (suggest) {
            var len: Int64
            var x = suggestList.getOrThrow().size - 1
            while (x >= 0) {
                var arr: ArrayList<String> = suggestList.getOrThrow().get(x).getOrThrow()
                len = arr.size
                var id: String
                for (y in 0..len) {
                    id = arr.get(y).getOrThrow()
                    if (!check.getOrThrow().contains(id)) {
                        if (off > 0) {
                            off--
                        } else {
                            result.append(id)
                            size++
                            if (size == limit) {
                                return result
                            }
                        }
                        check.getOrThrow().put(id, 1)
                    }
                }
                x--
            }
        }
        return result
    }
}
