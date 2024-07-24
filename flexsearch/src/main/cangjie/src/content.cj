/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2024. All rights reserved.
 */

package flexsearch

import std.collection.*
import encoding.json.*

public type Content = JsonValue

type ID = String

type Tag = String // single-label
type Tags = ArrayList<String> // multi-label
type TagData = HashMap<Tag, ArrayList<ID>>

type IndexField = String // single-index
type IndexFields = ArrayList<String> // multi-index

type StoreField = String // single-store
type StoreFields = ArrayList<String> // multi-store
type StoreData = HashMap<ID, JsonValue> // data extracted from Content

extend Content {

    func getStoreData(content: JsonValue, fields: StoreFields): JsonValue {
        let data: JsonObject = JsonObject()
        putStoreData(content, fields.toArray(), data)
        return data
    }
    func putStoreData(content: JsonValue, keys: Array<String>, data: JsonObject): Unit {
        let k: String = keys[0]
        if (content.asObject().containsKey(k.split("[")[0])) {
            // Assume that content must start with {}, that is, JsonObject as the outermost layer
            // It says here that key is obj key
            if (!k.contains("[]")) {
                let value: JsonValue = content.asObject()[k]
                // If k is the last k
                if (keys.toString().lastIndexOf(k).isSome() && keys.toString().lastIndexOf(k).getOrThrow() == keys.size) {
                    data.asObject().put(k, value)
                    return
                } 
                if (!k.endsWith(keys.toString())) {
                    // k is in the middle or at the beginning, so you need to make a space for k in the data first, and put an empty jsonObject
                    let newObj: JsonObject = JsonObject()
                    data.asObject().put(k, newObj)
                    // The purpose is to populate newObj with data, and newObj becomes the largest leaf node
                    putStoreData(value, keys[1..], newObj)
                    return
                }
            }
            
            if (k.contains("[]")) {
                let arr: Array<String> = k.split("[")
                let realkey: String = arr[0]
                let value: JsonValue = content.asObject()[realkey]
                // This shows that k is the key of a JsonArray
                if (keys.toString().lastIndexOf(k).isSome() && keys.toString().lastIndexOf(k).getOrThrow() == keys.size) {
                    data.put(realkey, value)
                    return
                }
                
                if (!realkey.endsWith(k)) {
                    // k is in the middle or at the beginning, so you have to make a space for k in the data first, and put an empty jsonArray
                    let newArray: JsonArray = JsonArray()
                    data.put(realkey, newArray)
                    // The purpose is to populate the value with data
                    let val: JsonArray = value.asArray()
                    for (i in 0..val.size()) {
                        let obj: JsonObject = JsonObject()
                        newArray.add(obj)
                        putStoreData(val[i], keys[1..], obj)
                    }
                    return
                }
            } else {
                throw JsonException("传入的 key 应该是 key[] 或 key 这种形式...")
            }
        }
    }


    /**
     * key or key1:key2:key3 or key1[]:key2 takes the nested value
     */
    func deepGetString(key: String): Array<String> {
        if (!key.isEmpty()) {
            let res: ArrayList<String> = ArrayList<String>()
            deepGet(this, key.split(":"), res, jv2str)
            return res.toArray()
        } else {
            return Array<String>()
        }
    }
    func deepGet<T>(value: JsonValue, keys: Array<String>, res: ArrayList<T>, trans: (JsonValue) -> T): Unit {
        let arr: Array<String> = keys[0].split("[")
        let realkey: String = arr[0]
        let realvalue: JsonValue = value.asObject()[realkey]
        let isLeafNode = keys.size == 1
        let isArrayNode = arr.size != 1

        // leafnode  not array
        if (isLeafNode && !isArrayNode) {
            res.append(trans(realvalue))
            return
        }
        // leafnode  is array
        if (isLeafNode && isArrayNode) {
            let arr: JsonArray = realvalue.asArray()
            for(i in 0..arr.size()){
                res.append(trans(arr[i]))
            }
            return
        }
        // not leafnode  not array
        if (arr.size == 1) {
            deepGet(value.asObject()[realkey], keys[1..], res, trans)
            return
        }
        // not leafnode  is array
        if (arr.size == 2) {
            for (v in realvalue.asArray().getItems()) {
                deepGet(v, keys[1..], res, trans)
            }
        }
    }
}
func jv2str(v: JsonValue): String {
    v.asString().getValue()
}
