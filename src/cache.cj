/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexSearch4cj
from std import regex.*

public open class CacheClass {

    private var cache = HashMap<String, String>()
    private var queue: ArrayList<String> = ArrayList<String>()
    private var limit: Int64 = -1

    public init(limit: Int64) {
        this.limit = limit   
    }

    protected func searchCache(query1: String, limit: Int64, options: IndexSearchOptions, indexs: Indexs): ArrayList<String> {
        var query = query1

        let caches = indexs.cache.getOrThrow().get(query)
        var cache = ArrayList<String>()
        if(!caches.isEmpty()) {
                cache = indexs.search(querys:query, limits:limit, options:options)
                indexs.cache.getOrThrow().set(query, cache.toString())
        }
        return cache
    }

    protected func set(key: String,value: String) {
        if(!this.cache.contains(key)){
            var queuelength = this.queue.size
            if(queuelength == this.limit){
                this.cache.remove(this.queue[queuelength - 1])
            }
            else{
                queuelength++
            }
            var x = queuelength - 1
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
        var cache1 = this.cache.get(key) ?? ""
        if((this.limit > 0) && !cache1.isEmpty()){
            var pos = ArrayListindex.indexOf(key,this.queue)  
            if(pos> 0){
                var tmp = this.queue[pos - 1]
                this.queue[pos - 1] = this.queue[pos]
                this.queue[pos] = tmp
            }
        }

        return cache1
    }

    protected func del(id: String) {
        let sc = ArrayListindex.indexOf(id,this.queue)
        if (sc >= 0) {
            this.queue.remove(sc)
            this.cache.remove(id)
        }
    }

}
