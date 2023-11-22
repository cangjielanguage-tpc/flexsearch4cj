/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexSearch4cj

public class Intersect {

    public static func intersect(arrays: ArrayList<ArrayList<ArrayList<Int64>>>, limit: Int64, offset: Int64, suggest: Bool): ArrayList<Int64> {
        let length: Int64 = arrays.size
        var off = offset
        var result: ArrayList<Int64> =  ArrayList<Int64>()
        var check: ?HashMap<Int64, Int64> = None
        var check_suggest: ?HashMap<Int64, Int64> = None
        var suggestList: ?ArrayList<ArrayList<Int64>> = None
        var size = 0
        if (suggest) {
            check_suggest = HashMap<Int64, Int64>()
            suggestList = ArrayList<ArrayList<Int64>>()
        }
        var x = length - 1
        while (x >= 0) {
            var word_arr: ArrayList<ArrayList<Int64>> = arrays.get(x).getOrThrow()
            let word_arr_len: Int64 = word_arr.size
            var check_new: HashMap<Int64, Int64> = HashMap<Int64, Int64>()
            var found: Bool
            if (check.isNone()) {
                found = true
            } else {
                found = false
            }
            for (y in 0..word_arr_len) {
                var arr: ArrayList<Int64> = word_arr.get(y).getOrThrow()
                let arr_len: Int64 = arr.size
                if (arr_len > 0) {
                    var check_idx: Int64
                    var id: Int64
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
                                    var tmp: ?ArrayList<Int64> = suggestList.getOrThrow().get(check_idx - 2)
                                    if (tmp.isNone()) {
                                        tmp = ArrayList<Int64>()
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
                var arr: ArrayList<Int64> = suggestList.getOrThrow().get(x).getOrThrow()
                len = arr.size
                var id: Int64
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

    public static func intersect_union(mandatory: ArrayList<Int64>, arrays: ArrayList<ArrayList<Int64>>): ArrayList<Int64> {
        var check: HashMap<Int64, Int64> = HashMap<Int64, Int64>()
        var union: HashMap<Int64, Int64> = HashMap<Int64, Int64>()
        var result: ArrayList<Int64> = ArrayList<Int64>()
        for (x in 0..mandatory.size) {
            check.put(mandatory.get(x).getOrThrow(), 1)
        }
        var len: Int64
        for (y in 0..arrays.size) {
            var arr: ArrayList<Int64> = arrays.get(y).getOrThrow()
            len = arr.size
            var id: Int64
            for (z in 0..len) {
                id = arr.get(z).getOrThrow()
                if (check.contains(id)) {
                    if (!union.contains(id)) {
                        union.put(id, 1)
                        result.append(id)
                    }
                }
            }
        }
        return result
    }
}
