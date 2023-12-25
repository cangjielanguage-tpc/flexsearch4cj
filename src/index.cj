package flexSearch4cj
from std import regex.*
from std import math.*

let ThreadLocalStemmer: ThreadLocal<ArrayList<(String, String)>> = ThreadLocal()
let ThreadLocalMatcher: ThreadLocal<ArrayList<(String, String)>> = ThreadLocal()
let ThreadLocalFilter: ThreadLocal<HashMap<String, Int>> = ThreadLocal()

public class Indexs <: IndexInterface{

    public var register: Boxdata
    private var encode: encodefunc
    private var resolution: Int64
    private var tokenize: String
    private var depth: Int64
    private var bidirectional: Bool
    public var optimize: Bool = false
    public var fastupdate: Bool = false
    private var minlength: Int64
    private var boost: ?boostfunc
    public var map: Boxdata
    public var ctx: Boxdata
    private var resolution_ctx: Int64 = -1
    private var rtl: Bool = false


    public init(options: IndexOptions,_register!: Boxdata = Boxdata()) {
        var tmp: String
        var resolutions: Int64

        var optimize: Bool
    
        this.encode= options.encode
    
        this.register=_register
        resolutions=options.resolution
        this.resolution = resolutions
        tmp=options.tokenize
        this.tokenize = tmp
        if(tmp == "strict") {
            this.depth = options.contextDepth
        }else {
            this.depth = 0
        }
        this.bidirectional = options.contextBidirectional
        this.optimize = options.optimize
        optimize = this.optimize
        this.fastupdate = options.fastupdate
        this.minlength = options.minlength

        this.boost = options.boost
        if(this.optimize) {
            this.map = Boxdata(resolutions){_ =>Boxdata("")}
        }else {
            this.map = Boxdata()
        }
        resolutions=options.contextResolution
        this.resolution_ctx = options.contextResolution

        if(this.optimize) {
            this.ctx = Boxdata(resolutions){_ =>Boxdata("")}
        }else {
            this.ctx = Boxdata()
        }
        this.rtl=options.rtl

        let lang: ?LanguageOptions = match (options.lang) {
            case Some(v) => Global.globalLang.get(v)
            case _ => None
        }
        if (let Some(v) <- options.stemmer) {
            ThreadLocalStemmer.set(initStemmerOrMatcher(v, true))
        } else if (let Some(v) <- lang?.stemmer) {
            ThreadLocalStemmer.set(initStemmerOrMatcher(v, true))
        }
        if (let Some(v) <- options.matcher) {
            ThreadLocalMatcher.set(initStemmerOrMatcher(v, false))
        } else if (let Some(v) <- lang?.matcher) {
            ThreadLocalMatcher.set(initStemmerOrMatcher(v, false))
        }
        if (let Some(v) <- options.filter) {
            ThreadLocalFilter.set(initFilter(v))
        } else if (let Some(v) <- lang?.filter) {
            ThreadLocalFilter.set(initFilter(v))
        }

        if(ConfigClass.SUPPORT_CACHE){
            this.cache =options.cache
        }
    } 

    public func append(id: String, content: String): Indexs {

        return this.add(id, content, true, false)
    }
    public func add(id: String, content: String): Indexs {
        return this.add(id, content,false,false)
    }
    protected func add(id: String, content: String, _append: ?Bool, _skip_update: ?Bool): Indexs {
        if(!(content.isEmpty()) && !(id.isEmpty())){
            if(!_skip_update.getOrThrow() && !_append.getOrThrow() && this.register.contains(id)){
                
                return this.update(id, content)
            }

            var contents = this.encode(content)
            var length = contents.size
            if(length > 0){
                var dupes_ctx =HashMap<String, HashMap<String,Int64>>()
                var dupes = HashMap<String, HashMap<String,Int64>>()
                var depth = this.depth
                var resolution = this.resolution

                for (i in 0..length) {
                    var term: String
                    if (this.rtl) {
                        term = contents[length - 1 - i]
                    }else {
                        term = contents[i]
                    }
                    var term_length = term.toRuneArray().size

                    if(!term.isEmpty() && (term_length >= this.minlength) && (depth!=0 || !dupes.contains(term))){
                        var score = get_score(resolution, length, i)
                        var token = ""
                        for (_ in 0..1) {
                            if(this.tokenize == "full") {
                                if(term_length > 3){
                                    for(x in 0..term_length) {
                                        var y = term_length
                                        while (y > x) {
                                            if((y - x) >= this.minlength){

                                                var partial_score = get_score(resolution, length, i, term_length:term_length, x:x)
                                                token = String(term.toRuneArray()[x..y])
                                                this.push_index(dupes, token, partial_score, id,append: _append)
                                            }
                                            y--
                                        }
                                    }

                                    break
                                }    
                            }
                            if(this.tokenize == "reverse") {
                                if(term_length > 2){
                                    var x = term_length - 1
                                    while (x > 0) {
                                        token = String(term.toRuneArray()[x]) + token

                                        if(token.size >= this.minlength){

                                            var partial_score = get_score(resolution, length, i, term_length:term_length, x:x)
                                            this.push_index(dupes, token, partial_score, id, append:_append)
                                        }
                                        x--
                                    }

                                    token = ""
                                }
                            }
          
                            if(this.tokenize == "forward") {
                                if(term_length > 1){

                                    for(x in 0..term_length){ 
                                        token += String(term.toRuneArray()[x])

                                        if(token.size >= this.minlength){

                                            this.push_index(dupes, token, score, id, append:_append)
                                        }
                                    }

                                    break
                                }
                            }
                           
                                if(this.boost.isSome()){

                                    score = min(Int64(Float64(score) / this.boost.getOrThrow()(contents, term, i)), resolution - 1)
                                }
                                this.push_index(dupes, term, score, id,append: _append)
                                if(depth != 0){ 
                                    if((length > 1) && (i < (length - 1))){
                                        var dupes_inner = HashMap<String, Int64>()
                                        var resolution = this.resolution_ctx
                                        var keyword = term
                                        var size = min(depth + 1, length - i)
                                        dupes_inner[keyword] = 1
                                        for(x in 0..size) {
                                            if (this.rtl) {
                                                term = contents[length - 1 - i - x]
                                            }else {
                                                term = contents[i + x]
                                            }
                                            if(!term.isEmpty() && (term.size >= this.minlength) && !dupes_inner.contains(term)){

                                                dupes_inner[term] = 1
                                                var get_score01: Int64 
                                                if ((length / 2) > resolution) {
                                                    get_score01 = resolution+0
                                                } else {
                                                    get_score01 = resolution+1
                                                }
                                                var context_score = get_score(get_score01, length, i, term_length:size - 1, x:x - 1)
                                                var swap = this.bidirectional && (term > keyword)
                                                if (swap) {
                                                    this.push_index(dupes_ctx, keyword , context_score, id, append:_append, keyword:term )
                                                } else {
                                                    this.push_index(dupes_ctx, term, context_score, id, append:_append,keyword:keyword)
                                                }
                                            }
                                        }
                                    }
                                }
                                break
                        }
                    }
                }
                if(!this.fastupdate){
                    this.register.map.put(id, Boxdata())
                }
            }
        }
        return this
    }

    private func get_score(resolution: Int64,length: Int64,i: Int64,term_length!: Option<Int64> = None,x!: Option<Int64> = None) {
        if (i <= 0) {
            return 0
        }
        var term_lengths: Int64
        var xs: Int64
        if(resolution > 1) {
            match (term_length) {
                    case Some(v) => 
                        term_lengths = v
                case None => 
                        term_lengths = 0
            }
            match (x) {
                    case Some(v) => 
                        xs = v
                case None => 
                        xs = 0
            }
            if((length + term_lengths) <= resolution) {
                return i + xs
            }else {
                return ((resolution - 1) / (length + term_lengths) * (i + xs) + 1) | 0
            }
        }else {
            return 0
        }
    }


    private func push_index(dupese: HashMap<String, HashMap<String,Int64>>, value: String, scores: Int64, id: String, append!: ?Bool= false, keyword!: Option<String> = None) { 
        var keywords = keyword ?? ""
        var dupes = dupese
        var arrs: Boxdata
        var arr: Boxdata
        var keywordBools: Bool = false
        if (keyword.isSome()) {
            arr = this.ctx
            arrs = arr
            if(dupes.contains(value)){
                if(dupes[value].contains(keyword.getOrThrow())){
                    keywordBools = true
                }
            }
        }else {
            arr = this.map
            arrs = arr
        }
        if(!dupes.contains(value) || (keyword.isSome() && !keywordBools)){
            if(this.optimize){
                arr =arr.getOrDefault(scores){=>Boxdata("")}
            }
            if(keyword.isSome()){
                var src: HashMap<String,Int64>
                if(!dupes.contains(value)) {
                    dupes.put(value,HashMap<String,Int64>())
                }
                src = dupes[value]
                src.put(keyword.getOrThrow(), 1)
                arr = arr.getOrDefault(keywords){=>Boxdata("")}
            }else {
                dupes.put(value, HashMap<String,Int64>())
            }
   
            arr = arr.getOrDefault(value){=>Boxdata("")}
            if(!this.optimize){
                arr = arr.getOrDefault(scores){=>Boxdata("")}
            }
            if(!append.getOrThrow() || (!arr.contains(id))){
                arr.append(Boxdata(id))
                if(this.fastupdate){
                    var tmp =  this.register.getOrDefault(id){=>Boxdata("")}
                    tmp.append(arr)
                }
            }
        }
    }

    public func search(querys!: String = "", limits!: Int64 = 100,options!: IndexSearchOptions = IndexSearchOptions()): ArrayList<String> {
        var result = ArrayList<ArrayList<ArrayList<String>>>()
        var length: Int64 = 0
        var limit: Int64 =limits
        var context: Bool 
        var suggest: Bool 
        var offset: Int64
        var option = options
        limit = option.limit
        offset = option.offset
        context = option.context
        suggest =  ConfigClass.SUPPORT_SUGGESTION && option.suggest

        var query =ArrayList<String>(querys)
        if(!querys.isEmpty()){
            query = this.encode(querys)
            length = query.size
            if(length > 1){
                var query_new  = ArrayList<String>()
                var dupes = HashMap<String, Int64>()
                
                var count = 0
                var term: String = ""
                for(i in 0..length) {
                    
                    term =query[i]

                    if(!term.isEmpty() && (term.size >= this.minlength) && !dupes.contains(term)){

                        if(!this.optimize && !suggest && !this.map.contains(term)){

                            return ArrayList<String>()
                        } else{

                            count++
                            query_new.append(term)
                            dupes[term] = 1
                        }
                    }
                }

                query = query_new
                length = query_new.size
            }
        }
        if(length<0){

            return ArrayList<String>()
        }
        if (limit == 0) {
            limit = 100
        }
        var depthls = this.depth!=0 && (length > 1) && context != false
        var index = 0
        var keyword: ?String = None

        if(depthls){

            keyword = query[0]
            index = 1
        } else {
            if(length > 1){

                query.sortBy({ rht: String, lht: String =>
                if (rht.size < lht.size) {
                    return Ordering.LT
                }
                if (rht.size > lht.size) {
                    return Ordering.GT
                }
                return Ordering.EQ
                } , stable: true)
                    }
                }
        var term: String
        var arr: ArrayList<String>
        while (index < length) {
            
            term = query[index]
            if(depthls){
                arr = this.add_result(result, suggest, limit, offset, length == 2, term, keyword:keyword)
      
                if(!suggest  || result.size >0){

                    keyword = term
                }
            } else{
                arr = this.add_result(result, suggest, limit, offset, length == 1, term)
            }
            
            if(!arr.isEmpty()){

                return arr
            }

            if(suggest && (index == length - 1)){
                var length_1 = result.size

                if(length_1 <= 0){ 
                    if(depthls){
                        depthls = false
                        index = -1

                        continue
                    }
                    return ArrayList<String>()
                } else if(length_1 == 1){ 
                    return single_result(result[0], limit, offset)
                }
            }
            index++
        }

        return Intersect.intersect(result, limit, offset, suggest: suggest)
    }

    private func add_result(results: ArrayList<ArrayList<ArrayList<String>>>, suggest:Bool, limit: Int64, offsets: Int64, single_term: Bool, term: String, keyword!: Option<String> = None): ArrayList<String> {
        var result = results
        var offset = offsets
        var word_arr = ArrayList<ArrayList<String>>()
        var arr: Boxdata
        if (keyword.isSome()) {
            arr = this.ctx
        }else {
            arr = this.map
        }
        if(!this.optimize){

            arr = get_array(arr, term, this.bidirectional, keyword)
        }
        if(arr.size > 0){
            var count: Int64 = 0
            var arr_len = 0
            if (keyword.isSome()) {
                arr_len = min(arr.size, this.resolution_ctx)
            }else{
                arr_len = min(arr.size, this.resolution)
            }
            var size = 0
            var tmp: Boxdata
            var len = 0
            for(x in 0..arr_len) {

                tmp = arr[x]

                if(tmp.size > 0){

                    if(this.optimize){

                        tmp = get_array(tmp, term, this.bidirectional, keyword)
                    }
                    if(offset >0){
                        if(tmp.arr.size > 0 && single_term){ 
                            len = tmp.arr.size

                            if(len <= offset){

                                offset -= len
                                tmp = Boxdata()
                            } else{ 
                                tmp.arr = tmp.arr[offset..]
                                offset = 0
                            }
                        }
                    }

                    if(tmp.size > 0){
                    
                        var tmparray: ArrayList<String> = ArrayList<String>()
                        for (i in tmp.arr) {
                           tmparray.append(i.get()) 
                        }
                        word_arr.append(tmparray)
                        count++
                        if(single_term){
                            size += tmp.arr.size

                            if(size >= limit){
                                break
                            }
                        }
                    }
                }
            }
            if(count > 0){

                if(single_term){

                    return single_result(word_arr, limit, 0)
                }

                result.append(word_arr)
                return ArrayList<String>()
            }
        }

        if (!suggest) {
            return ArrayList<String>()
        }
        return ArrayList<String>()
    }
    
    private func single_result(result: ArrayList<ArrayList<String>>,limit: Int64,offset: Int64): ArrayList<String> {
        var results:ArrayList<String>
        if(result.size == 1){
            results = result[0]
        } else{
            results = Common.concat(result)
        }
        if(offset >0 || (results.size > limit)) {
            return results[offset..offset + limit]
        } else {
            return results
        }
    }

    private func get_array(arrs: Boxdata,term: String, bidirectionals: Bool,keywords: Option<String>): Boxdata {
        var arr = arrs
        if(keywords.isSome()){
            var keyword = keywords.getOrThrow()
            var sc1: UInt32 = 0
            for (i in term) {
                sc1 += UInt32(i)
            }
            var sc2: UInt32 = 0
            for (i in term) {
                sc2 += UInt32(i)
            }
            var swap = bidirectionals && (sc1 > sc2)

            if (swap) {
                arr =arr.getOrDefault(term){=>Boxdata("")}
            }else {
                arr =arr.getOrDefault(keyword){=>Boxdata("")}
            }
            if (arr.get().size == 0) {
                if (swap) {
                    arr =arr.getOrDefault(keyword){=>Boxdata("")}
                }else {
                    arr =arr.getOrDefault(term){=>Boxdata("")}
                }
            }

        } else {
            arr =arr.getOrDefault(term){=>Boxdata("")}
        }
        return arr
    }   

    public func contain(id: String){
        return this.register.contains(id)
    }

    public func update(id: String, content: String): Indexs{
       return this.remove(id).add(id, content)
    }

    public func remove(id: String): Indexs {
        return this.remove(id,None)
    }
    protected func remove(id: String, _skip_deletion: Option<Bool>): Indexs{
        if(this.register.contains(id)) {
            var refs = this.register.getOrDefault(id){=>Boxdata("")}
            if(!refs.toString().isEmpty()){
                if(this.fastupdate){
                    if (refs.isArr()) {
                        for(i in 0..refs.arr.size){
                            var tmp = refs.arr[i]
                            tmp.splice(tmp.indexOf(id), 1)
                        }
                    }
                } else{
                    remove_index(this.map, id, this.resolution, this.optimize)
                    if(this.depth != 0){
                        remove_index(this.ctx, id, this.resolution_ctx, this.optimize)
                    }
                }


                if (!(_skip_deletion.isSome() && _skip_deletion.getOrThrow())) {
                    this.register.remove(id)
                }
                if(ConfigClass.SUPPORT_CACHE && this.cache.isSome()){
                    this.cache.getOrThrow().del(id)
                }
            }
        }
        return this
    }

    private func remove_index(maps: Boxdata, id: String,res: Int64,optimize: Bool, resolution!: Option<Int64> = None): Int64 {
        var resolutions = 0
        var count = 0
        var map = maps 
        if(map.isArr()){
            if(resolution.isNone()){
                resolutions = min(map.size, res)

                var arr: Boxdata
                for(x in 0..resolutions) {
                    arr = map[x]
                    if(arr.size > 0){
                        count = remove_index(arr, id, res, optimize, resolution: resolution)

                        if(!optimize && count == 0){

                            map.remove(x)
                        }
                    }
                }
            }else {
                var aste = ArrayList<String>()
                for (i in map.arr) {
                    aste.append(i.get())
                }
                var pos = ArrayListindex.indexOf(id,aste)
                if(pos != -1){

                // fast path, when length is 1 or lower then the whole field gets deleted

                    if(map.size > 1){

                        map.splice(pos, 1)
                        count++
                    }
                } else{
                   count++ 
                }
            }
        } else {
                let scc: HashMapIterator<String, Boxdata> = HashMapIterator(map.map)
                for((key,_) in scc){

                    count = remove_index(map[key], id, res, optimize, resolution: resolution)
                    if(count == 0){

                        scc.remove()
                    }
                }

        }
        return count
    }

    public func addAsync(id: String, content: String, callback!: ?callbackfunc = None): Future<Indexs> {
        let fut: Future<Indexs> = spawn {
            if (callback.isSome()) {
                callback.getOrThrow()(this.add(id,content))
            }else {
                this.add(id,content)
            }
            return this
        }
        return fut
    }

    public func appendAsync(id: String, content: String, callback!: ?callbackfunc = None): Future<Indexs> {
        let fut: Future<Indexs> = spawn {
            if (callback.isSome()) {
                callback.getOrThrow()(this.append(id,content))
            }else {
                this.append(id,content)
            }
            return this
        }
        return fut
    }

    public func updateAsync(id: String, content: String, callback!: ?callbackfunc = None): Future<Indexs> {
        let fut: Future<Indexs> = spawn {
            if (callback.isSome()) {
                callback.getOrThrow()(this.update(id,content))
            }else {
                this.update(id,content)
            }
            return this
        }
        return fut
    }

    public func removeAsync(id: String,callback!: ?callbackfunc = None): Future<Indexs> {
        let fut: Future<Indexs> = spawn {
            if (callback.isSome()) {
                callback.getOrThrow()(this.remove(id))
            }else {
                this.remove(id)
            }
            return this
        }
        return fut
    }

    public func searchAsync(callback!: ?callbacksearchfunc = None, querys!: String = "", limits!: Int64 = 100,options!: IndexSearchOptions = IndexSearchOptions()): Future<ArrayList<String>> {
        let fut: Future<ArrayList<String>> = spawn {
            let IndexSearchResult = this.search(querys:querys,limits:limits,options:options)
            if (callback.isSome()) {
                callback.getOrThrow()(IndexSearchResult)
                return IndexSearchResult
            }else {
                return IndexSearchResult
            }
        }
        return fut
    }

    private func asyncIndex(callback: CallbackExport, key: String, index_doc: Int64, index: Int64, data: FlexSearchPojo): Unit {
        spawn {
            callback(key, data)
            var ind = index
            ind++
            this.exportIndex(key, callback, index_doc, index: ind)
        }
    }

    public func importIndex(key: String, data: FlexSearchPojo): Unit {
        let keys = key.split(".")
        var k = keys[keys.size -1]
        match (k) {
            case "cfg" =>
                this.optimize = data.opt ?? false
            case "reg" =>
                this.fastupdate = false
                this.register = data.register
            case "map" =>
                this.map = data.map
            case "ctx" =>
                this.ctx = data.ctx
            case _ => ()
        }
    }

    public func exportIndex(field: String, callback: CallbackExport, index_doc: Int64 , index!: Int64 = 0): Bool {
        var key: String =""
        var data = FlexSearchPojo()
        match (index) {
            case 0 =>
                key = "reg"
                if(this.fastupdate){
                    for((keys,_) in this.register.map){
                        this.register.map.put(keys, Boxdata())
                    }
                }else {
                    data.register=this.register
                }
            case 1 =>
                key = "cfg"
                data.doc = 0
                if(this.optimize) {
                    data.opt= true
                }else {
                    data.opt= false
                }
            case 2 =>
                key = "map"
                data.map = this.map
            case 3 =>
                key = "ctx"
                data.ctx = this.ctx
            case _ => return false
        }
        var fields = field
        if (field.isEmpty()) {
            fields = key
        }else {
            fields = field + "." + key
        }
        asyncIndex(callback, fields, index_doc, index, data)
        return true
    }

}
public type callbackfunc = (Indexs)->Unit
public type callbacksearchfunc = (ArrayList<String>)->Unit
