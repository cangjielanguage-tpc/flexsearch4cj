/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexSearch4cj

public type Content = JsonValue

type ID = String

type Tag = String // 单标签
type Tags = ArrayList<String> // 多标签
type TagData = HashMap<Tag, ArrayList<ID>> // Content根据Tag归类

type IndexField = String // 单索引字段
type IndexFields = ArrayList<String> // 多索引字段
// type IndexData = HashMap<IndexField, Index> // 索引字段对应索引对象  Index.add(ID,IndexFieldValue,opt)

type StoreField = String // 单数据字段
type StoreFields = ArrayList<String> // 多数据字段
type StoreData = HashMap<ID, JsonValue> // 从Content提取的数据

extend Content {

    func getStoreData(content: JsonValue, fields: StoreFields): JsonValue {
        let data = JsonObject()
        putStoreData(content, fields.toArray(), data)
        return data
    }
    func putStoreData(content: JsonValue, keys: Array<String>, data: JsonObject): Unit {
        let k = keys[0]
        if (content.asObject().containsKey(k)) {
            // 假设 content 开头一定是 {} 开头，也就是 JsonObject 作为最外层
            // 这里说明 key 是 obj key
            if (!k.contains("[]")) {
                let value: JsonValue = content.asObject()[k]
                // 如果 k 是最后一个 k
                if (keys.toString().lastIndexOf(k).isSome() && keys.toString().lastIndexOf(k).getOrThrow() == keys.size) {
                    data.asObject().put(k, value)
                    return
                } 
                if (!k.endsWith(keys.toString())) {
                    // k 在中间位置或开头，那么要先给 data 里的 k 的位置先开辟一个空间，放一个空的 jsonObject
                    let newObj = JsonObject()
                    data.asObject().put(k, newObj)
                    // 目的是为了给 newObj 填充数据， newObj 成为最大的叶子节点
                    putStoreData(value, keys[1..], newObj)
                    return
                }
            }
            
            if (k.contains("[]")) {
                let arr = k.split("[")
                let realkey = arr[0]
                let value: JsonValue = content.asObject()[realkey]
                // 这里说明 k 是一个 JsonArray 的 key
                if (keys.toString().lastIndexOf(k).isSome() && keys.toString().lastIndexOf(k).getOrThrow() == keys.size) {
                    data.put(realkey, value)
                    return
                }
                
                if (!realkey.endsWith(k)) {
                    // k 在中间位置或开头，那么要先给 data 里的 k 的位置先开辟一个空间，放一个空的 jsonArray
                    let newArray = JsonArray()
                    data.put(realkey, newArray)
                    // 目的是向 value 中填充数据
                    var val = value.asArray()
                    for (i in 0..val.size()) {
                        var obj = JsonObject()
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
     * 支持 key 或 key1:key2:key3 或 key1[]:key2 取嵌套value
     */
    func deepGetString(key: String): Array<String> {
        let res = ArrayList<String>()
        deepGet(this, key.split(":"), res, jv2str)
        return res.toArray()
    }
    /**
     * 支持 key 或 key1:key2:key3 或 key1[]:key2 取嵌套value
     */
    func deepGet(key: String): Array<JsonValue> {
        let res = ArrayList<JsonValue>()
        deepGet(this, key.split(":"), res, jv2jv)
        return res.toArray()
    }
    func deepGet<T>(value: JsonValue, keys: Array<String>, res: ArrayList<T>, trans: (JsonValue) -> T): Unit {
        let arr = keys[0].split("[")
        let realkey = arr[0]
        let realvalue = value.asObject()[realkey]
        let isLeafNode = keys.size == 1
        let isArrayNode = arr.size != 1

        // leafnode  not array
        if (isLeafNode && !isArrayNode) {
            res.append(trans(realvalue))
            return
        }
        // leafnode  is array
        if (isLeafNode && isArrayNode) {
            let arr = realvalue.asArray()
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
func jv2jv(v: JsonValue): JsonValue {
    v
}
func jv2str(v: JsonValue): String {
    v.asString().getValue()
}

extend JsonValue{
    func find(key:String):JsonValue{
        let obj:JsonValue = this.asObject().get(key) ?? JsonObject()
        this.asObject().put(key,obj)
        obj
    }
    func find(index:Int64):JsonValue{
        this.asArray()[index]
    }
    func set(key:String, value:JsonValue):Unit{
        this.asObject().put(key,value)
    }
    func append(value:JsonValue):Unit{
        this.asArray().add(value)
    }
}
