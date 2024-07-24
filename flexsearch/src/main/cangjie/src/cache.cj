/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2024. All rights reserved.
 */

package flexsearch

import std.regex.*
import std.collection.*
public open class CacheClass {

    private let cache = HashMap<String, String>()
    private let queue: ArrayList<String> = ArrayList<String>()
    private var limit: Int64 = -1

    /*
     * one parameter construction of CacheClass
     * @param limit - type of Int64
    */
    public init(limit: Int64) {
        this.limit = limit   
    }

    protected func searchCache(query: String, options: IndexSearchOptions, indexs: Index): ArrayList<String> {
        let caches: String = indexs.cache.getOrThrow().get(query)
        var cache: ArrayList<String> = ArrayList<String>()
        if(!caches.isEmpty()) {
            cache = indexs.search(querys:query, options:options)
            indexs.cache.getOrThrow().set(query, cache.toString())
        }
        return cache
    }

    protected func set(key: String,value: String) {
        if(!this.cache.contains(key)){
            var queuelength: Int64 = this.queue.size
            if(queuelength == this.limit){
                this.cache.remove(this.queue[queuelength - 1])
            }
            else{
                queuelength++
            }
            var x: Int64 = queuelength - 1
            while (x > 0) {
                this.queue.append(this.queue[x - 1])
                x--
            }
            if (this.queue.size >0 ) {
                this.queue[0] = key
            }else {
                this.queue.append(key)
            }
        }
        this.cache[key] = value
    }

    protected func get(key: String): String {
        var cache1: String = this.cache.get(key) ?? ""
        if((this.limit > 0) && !cache1.isEmpty()){
            let pos: Int64 = ArrayListindex.indexOf(key,this.queue)  
            if(pos> 0){
                let tmp: String = this.queue[pos - 1]
                this.queue[pos - 1] = this.queue[pos]
                this.queue[pos] = tmp
            }
        }

        return cache1
    }

    protected func del(id: String) {
        let sc: Int64 = ArrayListindex.indexOf(id,this.queue)
        if (sc >= 0) {
            this.queue.remove(sc)
            this.cache.remove(id)
        }
    }

}
