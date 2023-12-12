/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexSearch4cj
from std import regex.*

public class CacheClass {

    private var cache = HashMap<String, String>()
    private var queue: ArrayList<String> = ArrayList<String>()
    private var limit: Int64 = -1

    public init(limit: Int64) {
        this.limit = limit   
    }

    public func searchCache(query1: String, limit: Int64, options: IndexSearchOptions, indexs: Indexs): ArrayList<String> {
        var query = query1

        let caches = indexs.cache.getOrThrow().get(query)
        var cache = ArrayList<String>()
        if(!caches.isEmpty()) {
                cache = indexs.search(query, limit, options)
                indexs.cache.getOrThrow().set(query, caches)
        }
        return cache
    }

    public func set(key: String,value: String) {
        if(!this.cache.contains(key)){
            var queuelength = this.queue.size

            if(queuelength == this.limit){

                this.cache.remove(this.queue[queuelength - 1])
            }
            else{

                queuelength++
            }

            for(i in 0..(queuelength - 1)){

                this.queue[queuelength-1-i] = this.queue[queuelength-1-i - 1]
            }
            for(i in 0..(queuelength - 1)){
                this.queue[queuelength-1-i] = this.queue[queuelength-1-i - 1]
            }

            this.queue[0] = key
        }
        this.cache[key] = value
    }

    public func get(key: String): String {

        var cache1 = this.cache[key]

        if((this.limit > 0) && cache1.isEmpty()){
            var pos = 1    
            if(pos> 0){

                var tmp = this.queue[pos - 1]
                this.queue[pos - 1] = this.queue[pos]
                this.queue[pos] = tmp
            }
        }

        return cache1
    }

    public func del(id: String) {
        var i = 0
        while (i<this.queue.size) {
            
        
            var key = this.queue[i]
            var item = this.cache[key]

            if(item.indexOf(id).getOrThrow() != -1){

                i--
                if(i < 0) {
                    this.queue.remove(0)
                } else {
                    this.queue.remove(i)
                }  
                this.cache.remove(key)
            }
            i++
        }
    }

}
