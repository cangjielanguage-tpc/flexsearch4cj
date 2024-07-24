/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2024. All rights reserved.
 */
package flexsearch

import std.collection.*
import std.regex.*
import std.math.*

let ThreadLocalStemmer: ThreadLocal<ArrayList<(String, String)>> = ThreadLocal()
let ThreadLocalMatcher: ThreadLocal<ArrayList<(String, String)>> = ThreadLocal()
let ThreadLocalFilter: ThreadLocal<HashMap<String, Int>> = ThreadLocal()

public class Index {
    var result: ArrayList<ArrayList<ArrayList<String>>> = ArrayList<ArrayList<ArrayList<String>>>()
    var word_arr: ArrayList<ArrayList<String>> = ArrayList<ArrayList<String>>()
    var register: Boxdata
    private var encode: EncodeFunc
    private var resolution: Int64
    private var tokenize: String
    private var depth: Int64
    private var bidirectional: Bool
    public var optimize: Bool = false
    public var fastupdate: Bool = false
    private var minlength: Int64
    private var boost: ?BoostFunc
    var map: Boxdata
    var ctx: Boxdata
    private var resolution_ctx: Int64 = -1
    private var rtl: Bool = false
    private var exportData = HashMap<String, Any>()
    public var cache: ?CacheClass = None

    /**
    * Constructs an Index, with the predefined policy specified as Preset recommended
    * The options-IndexOptions parameter is used for the query logic
    */
    public init(options: IndexOptions) {
        this(options,Boxdata())
    }
    init(options: IndexOptions, _register: Boxdata ) {
        this.register = _register
        this.encode = options.encode
        this.rtl = options.rtl
        this.tokenize = options.tokenize
        this.depth = if (this.tokenize == "strict") {
            options.contextDepth
        } else {
            0
        }
        this.bidirectional = options.contextBidirectional
        this.fastupdate = options.fastupdate
        this.minlength = options.minlength
        this.boost = options.boost
        this.optimize = options.optimize
        this.resolution = if (options.resolution> 0) {
            options.resolution
        } else {
            0
        }
        this.resolution_ctx = options.contextResolution
        (this.map, this.ctx) = if (this.optimize) {
            (Boxdata(this.resolution) {_ => Boxdata("")}, Boxdata(this.resolution_ctx) {_ => Boxdata("")})
        } else {
            (Boxdata(), Boxdata())
        }
        if (let Some(v) <- options.matcher) {
            ThreadLocalMatcher.set(initStemmerOrMatcher(v, false))
        }
        if (let Some(v) <- options.stemmer) {
            ThreadLocalStemmer.set(initStemmerOrMatcher(v, true))
        }
        if (let Some(v) <- options.filter) {
            ThreadLocalFilter.set(initFilter(v))
        }
        if (ConfigClass.SUPPORT_CACHE) {
            this.cache = options.cache
        }
    }

    /**
    * Append data
    *
    * Parameter id-string indicates the index ID
    * Parameter Content-string, index content
    *
    * Return value Index - Returns the Index object
    */
    public func append(id: String, content: String): Index {
        return this.add(id, content, true, false)
    }

    /**
    * Add data
    *
    * Parameter id-string indicates the index ID
    * Parameter Content-string, index content
    *
    * Return value Index - Returns the Index object
    */
    public func add(id: String, content: String): Index {
        return this.add(id, content, false, false)
    }
    protected func add(id: String, content: String, _append: ?Bool, _skip_update: ?Bool): Index {
        if (!(content.isEmpty()) && !(id.isEmpty())) {
            if (!_skip_update.getOrThrow() && !_append.getOrThrow() && this.register.contains(id)) {
                return this.update(id, content)
            }
            let contents: ArrayList<String> = this.encode(content)
            let length: Int64 = contents.size
            if (length > 0) {
                let dupes_ctx: HashMap<String, HashMap<String, Int64>> = HashMap<String, HashMap<String, Int64>>()
                let dupes = HashMap<String, HashMap<String, Int64>>()
                let depth: Int64 = this.depth
                let resolution: Int64 = this.resolution
                for (i in 0..length) {
                    var term: String
                    if (this.rtl) {
                        term = contents[length - 1 - i]
                    } else {
                        term = contents[i]
                    }
                    let term_length: Int64 = term.toRuneArray().size
                    if (!term.isEmpty() && (term_length >= this.minlength) && (depth != 0 || !dupes.contains(term))) {
                        var score: Int64 = get_score(resolution, length, i)
                        var token: String = ""
                        for (_ in 0..1) {
                            if (this.tokenize == "full") {
                                if (term_length > 3) {
                                    for (x in 0..term_length) {
                                        var y: Int64 = term_length
                                        while (y > x) {
                                            if ((y - x) >= this.minlength) {
                                                let partial_score: Int64 = get_score(resolution, length, i, term_length: term_length, x: x)
                                                token = String(term.toRuneArray()[x..y])
                                                this.push_index(dupes, token, partial_score, id, append: _append)
                                            }
                                            y--
                                        }
                                    }
                                    break
                                }
                            }
                            if (this.tokenize == "reverse") {
                                if (term_length > 2) {
                                    var x: Int64 = term_length - 1
                                    while (x > 0) {
                                        token = String(term.toRuneArray()[x]) + token
                                        if (token.size >= this.minlength) {
                                            let partial_score: Int64 = get_score(resolution, length, i, term_length: term_length, x: x)
                                            this.push_index(dupes, token, partial_score, id, append: _append)
                                        }
                                        x--
                                    }
                                    token = ""
                                }
                            }
                            if (this.tokenize == "forward") {
                                if (term_length > 1) {
                                    for (x in 0..term_length) {
                                        token += String(term.toRuneArray()[x])
                                        if (token.size >= this.minlength) {
                                            this.push_index(dupes, token, score, id, append: _append)
                                        }
                                    }
                                    break
                                }
                            }
                            if (this.boost.isSome()) {
                                score = min(Int64(Float64(score) / this.boost.getOrThrow()(contents, term, i)), resolution - 1)
                            }
                            this.push_index(dupes, term, score, id, append: _append)
                            if (depth != 0) {
                                if ((length > 1) && (i < (length - 1))) {
                                    var dupes_inner: HashMap<String, Int64> = HashMap<String, Int64>()
                                    let resolution: Int64 = this.resolution_ctx
                                    let keyword: String = term
                                    let size: Int64 =  if (depth == Int64.Max) {
                                        min(Int64.Max, length - i)
                                    }else {
                                        min(depth + 1, length - i)
                                    }
                                    dupes_inner[keyword] = 1
                                    for (x in 0..size) {
                                        if (this.rtl) {
                                            term = contents[length - 1 - i - x]
                                        } else {
                                            term = contents[i + x]
                                        }
                                        if (!term.isEmpty() && (term.size >= this.minlength) &&
                                            !dupes_inner.contains(term)) {
                                            dupes_inner[term] = 1
                                            var get_score01: Int64
                                            if ((Float64(length) / 2.0) > Float64(resolution)) {
                                                get_score01 = resolution + 0
                                            } else {
                                                get_score01 = resolution + 1
                                            }
                                            let context_score: Int64 = get_score(get_score01, length, i, term_length: size - 1, x: x - 1)
                                            let swap: Bool = this.bidirectional && (term > keyword)
                                            if (swap) {
                                                this.push_index(dupes_ctx, keyword, context_score, id, append: _append, keyword: term)
                                            } else {
                                                this.push_index(dupes_ctx, term, context_score, id, append: _append, keyword: keyword)
                                            }
                                        }
                                    }
                                }
                            }
                            break
                        }
                    }
                }
                if (!this.fastupdate) {
                    this.register.map.put(id, Boxdata())
                }
            }
        }
        return this
    }

    private func get_score(resolution: Int64, length: Int64, i: Int64, term_length!: Option<Int64> = None, x!: Option<Int64> = None) {
        if (i <= 0) {
            return 0
        }
        if (resolution <= 1) {
            return 0
        }
        var term_lengths: Int64
        var xs: Int64
        match (term_length) {
            case Some(v) => term_lengths = v
            case None => term_lengths = 0
        }
        match (x) {
            case Some(v) => xs = v
            case None => xs = 0
        }
        if ((length + term_lengths) <= resolution) {
            return i + xs
        } else {
            return Int64((Float64(resolution - 1) / Float64(length + term_lengths) * Float64(i + xs) + 1.0))
        }
    }

    private func push_index(dupese: HashMap<String, HashMap<String, Int64>>, value: String, scores: Int64, id: String, append!: ?Bool = false, keyword!: Option<String> = None) {
        let keywords: String = keyword ?? ""
        var dupes = dupese
        var arrs: Boxdata
        var arr: Boxdata
        var keywordBools: Bool = false
        if (keyword.isSome()) {
            arr = this.ctx
            arrs = arr
            if (dupes.contains(value)) {
                if (dupes[value].contains(keyword.getOrThrow())) {
                    keywordBools = true
                }
            }
        } else {
            arr = this.map
            arrs = arr
        }
        if (!dupes.contains(value) || (keyword.isSome() && !keywordBools)) {
            if (this.optimize) {
                arr = arr.getOrDefault(scores) { => Boxdata("")}
            }
            if (keyword.isSome()) {
                var src: HashMap<String, Int64>
                if (!dupes.contains(value)) {
                    dupes.put(value, HashMap<String, Int64>())
                }
                src = dupes[value]
                src.put(keyword.getOrThrow(), 1)
                arr = arr.getOrDefault(keywords) { => Boxdata("")}
            } else {
                dupes.put(value, HashMap<String, Int64>())
            }
            arr = arr.getOrDefault(value) { => Boxdata("")}
            if (!this.optimize) {
                arr = arr.getOrDefault(scores) { => Boxdata("")}
            }
            if (!append.getOrThrow() || arr.indexOf(id) == -1) {
                arr.append(Boxdata(id))
                if (this.fastupdate) {
                    var tmp: Boxdata = this.register.getOrDefault(id) { => Boxdata("")}
                    tmp.append(arr)
                }
            }
        }
    }

    /**
    * Query according to the specified criteria, the default value is used if not specified
    *
    * Parameter querys-String, default value is null
    * Parameter options-IndexSearchOptions, default value is null construct
    *
    * Return value ArrayList<String> - Returns a collection of search contents
    */
    public func search(querys!: String = "", options!: IndexSearchOptions = IndexSearchOptions()): ArrayList<String> {
        this.result.clear()
        var length: Int64
        let suggest: Bool = ConfigClass.SUPPORT_SUGGESTION && options.suggest
        let offset: Int64 = options.offset
        var limit: Int64 = options.limit
        var query: ArrayList<String>
        if (!querys.isEmpty()) {
            query = this.encode(querys)
            length = query.size
            if (length > 1) {
                var query_new: ArrayList<String> = ArrayList<String>(length)
                var dupes: HashMap<String, Int64> = HashMap<String, Int64>(length)
                var count = 0
                var term: String 
                for (i in 0..length) {
                    term = query[i]
                    if (!term.isEmpty() && (term.size >= this.minlength) && !dupes.contains(term)) {
                        if (!this.optimize && !suggest && !this.map.contains(term)) {
                            return ArrayList<String>(1)
                        } else {
                            count++
                            query_new.append(term)
                            dupes[term] = 1
                        }
                    }
                }
                query = query_new
                length = query_new.size
            }
        } else {
            length = 0
            query = ArrayList<String>()
        }
        if (limit <= 0) {
            limit = 100
        }
        var depthls: Bool = this.depth != 0 && (length > 1)
        var index: Int64
        var keyword: ?String
        if (depthls) {
            keyword = query[0]
            index = 1
        } else {
            index = 0
            keyword = None
            if (length > 1) {
                query.sortBy(stable: false, comparator:
                    {
                        rht: String, lht: String =>
                        if (rht.size < lht.size) {
                            return Ordering.LT
                        }
                        if (rht.size > lht.size) {
                            return Ordering.GT
                        }
                        return Ordering.EQ
                    }
                )
            }
        }
        var term: String
        var arr: ?ArrayList<String>
        while (index < length) {
            term = query[index]
            if (depthls) {
                arr = this.add_result(result, suggest, limit, offset, length == 2, term, keyword: keyword)
                if (!suggest || result.size > 0) {
                    keyword = term
                }
            } else {
                arr = this.add_result(result, suggest, limit, offset, length == 1, term)
            }
            if (arr.isSome()) {
                return arr.getOrThrow()
            }
            if (suggest && (index == length - 1)) {
                let length_1: Int64 = result.size
                if (length_1 <= 0) {
                    if (depthls) {
                        depthls = false
                        index = -1
                        continue
                    }
                    return ArrayList<String>(1)
                } else if (length_1 == 1) {
                    return single_result(result[0], limit, offset)
                }
            }
            index++
        }
        return Intersect.intersect(result, limit, offset, suggest: suggest)
    }

    private func add_result(results: ArrayList<ArrayList<ArrayList<String>>>, suggest: Bool, limit: Int64,
        offsets: Int64, single_term: Bool, term: String, keyword!: Option<String> = None): ?ArrayList<String> {
        var result: ArrayList<ArrayList<ArrayList<String>>> = results
        var offset: Int64 = offsets
        var arr: Boxdata
        if (keyword.isSome()) {
            arr = this.ctx
        } else {
            arr = this.map
        }
        if (!this.optimize) {
            arr = get_array(arr, term, this.bidirectional, keyword)
        }
        if (arr.size > 0) {
            var count: Int64 = 0
            var arr_len: Int64
            if (keyword.isSome()) {
                arr_len = min(arr.size, this.resolution_ctx)
            } else {
                arr_len = min(arr.size, this.resolution)
            }
            var size: Int64 = 0
            var tmp: Boxdata
            var len: Int64
            word_arr.clear()
            for (x in 0..arr_len) {
                tmp = arr[x]
                if (tmp.size > 0) {
                    if (this.optimize) {
                        tmp = get_array(tmp, term, this.bidirectional, keyword)
                    }
                    if (offset > 0) {
                        if (tmp.arr.size > 0 && single_term) {
                            len = tmp.arr.size
                            if (len <= offset) {
                                offset -= len
                                tmp = Boxdata()
                            } else {
                                tmp.arr = tmp.arr[offset..]
                                offset = 0
                            }
                        }
                    }
                    if (tmp.size > 0) {
                        var tmparray: ArrayList<String> = ArrayList<String>(tmp.arr.size)
                        for (i in tmp.arr) {
                            tmparray.append(i.get())
                        }
                        word_arr.append(tmparray)
                        count++
                        if (single_term) {
                            size += tmp.arr.size
                            if (size >= limit) {
                                break
                            }
                        }
                    }
                }
            }
            if (count > 0) {
                if (single_term) {
                    return single_result(word_arr, limit, 0)
                }
                result.append(word_arr.clone())
                return None
            }
        }
        if (suggest) {
            return None
        }
        return ArrayList<String>(1)
    }

    private func single_result(result: ArrayList<ArrayList<String>>, limit: Int64, offset: Int64): ArrayList<String> {
        var results: ArrayList<String>
        if (result.size == 1) {
            results = result[0]
        } else {
            results = Common.concat(result)
        }
        if (offset > 0 || (results.size > limit)) {
            return results[offset..offset + limit]
        } else {
            return results
        }
    }

    private func get_array(arrs: Boxdata, term: String, bidirectionals: Bool, keywords: Option<String>): Boxdata {
        var arr: Boxdata = arrs
        if (keywords.isSome()) {
            let keyword: String = keywords.getOrThrow()
            let swap: Bool = bidirectionals && (term > keyword)
            if (swap) {
                arr =arr.getKeys(term)
            } else {
                arr =arr.getKeys(keyword)
            }
            if (arr.get().size == 0) {
                if (swap) {
                    arr =arr.getKeys(keyword)
                } else {
                    arr =arr.getKeys(term)
                }
            }
        } else {
            arr =arr.getKeys(term)
        }
        return arr
    }

    /**
    * Determine whether data exists
    *
    * Parameter id-string indicates the index ID
    *
    * Returned value Bool - Returned value if true, the data exists, if false, the data does not exist
    */
    public func contain(id: String) {
        return this.register.contains(id)
    }

    /**
    * Update data based on ID
    *
    * Parameter id-string indicates the index ID
    * Parameter Content-string, index content
    *
    * Return value Index - Returns the Index object
    */
    public func update(id: String, content: String): Index {
        return this.remove(id).add(id, content)
    }

    /**
    * Delete data based on ID
    *
    * Parameter id-string indicates the index ID
    *
    * Return value Index - Returns the Index object
    */
    public func remove(id: String): Index {
        return this.remove(id, None)
    }
    protected func remove(id: String, _skip_deletion: Option<Bool>): Index {
        if (this.register.contains(id)) {
            let refs: Boxdata = this.register.getOrDefault(id) { => Boxdata("")}
            if (!refs.toString().isEmpty()) {
                if (this.fastupdate) {
                    if (refs.isArr()) {
                        for (i in 0..refs.arr.size) {
                            var tmp: Boxdata = refs.arr[i]
                            tmp.splice(tmp.indexOf(id), 1)
                        }
                    }
                } else {
                    remove_index(this.map, id, this.resolution, this.optimize)
                    if (this.depth != 0) {
                        remove_index(this.ctx, id, this.resolution_ctx, this.optimize)
                    }
                }
                if (!(_skip_deletion.isSome() && _skip_deletion.getOrThrow())) {
                    this.register.remove(id)
                }
                if (ConfigClass.SUPPORT_CACHE && this.cache.isSome()) {
                    this.cache.getOrThrow().del(id)
                }
            }
        }
        return this
    }

    private func remove_index(maps: Boxdata, id: String, res: Int64, optimize: Bool, resolution!: Option<Int64> = None): Int64 {
        var resolutions: Int64 = 0
        var count: Int64 = 0
        var map: Boxdata = maps
        if (map.isArr()) {
            if (resolution.isNone()) {
                resolutions = min(map.size, res)
                var arr: Boxdata
                for (x in 0..resolutions) {
                    arr = map[x]
                    if (arr.size > 0) {
                        count = remove_index(arr, id, res, optimize, resolution: resolution)
                        if (!optimize && count == 0) {
                            map.remove(x)
                        }
                    }
                }
            } else {
                var aste: ArrayList<String> = ArrayList<String>()
                for (i in map.arr) {
                    aste.append(i.get())
                }
                var pos: Int64 = ArrayListindex.indexOf(id, aste)
                if (pos != -1) {
                    // fast path, when length is 1 or lower then the whole field gets deleted
                    if (map.size > 1) {
                        map.splice(pos, 1)
                        count++
                    }
                } else {
                    count++
                }
            }
        } else {
            let scc: HashMapIterator<String, Boxdata> = HashMapIterator(map.map)
            for ((key, _) in scc) {
                count = remove_index(map[key], id, res, optimize, resolution: resolution)
                if (count == 0) {
                    scc.remove()
                }
            }
        }
        return count
    }

    /**
    * Add data asynchronously
    *
    * Parameter id-string indicates the index ID
    * Parameter Content-string, index content
    * parameter callback -? callbackfunc, for details about the type of callback function
    *
    * Return value Future<Index>
    */
    public func addAsync(id: String, content: String, callback!: ?callbackfunc = None): Future<Index> {
        let fut: Future<Index> = spawn {
            if (callback.isSome()) {
                callback.getOrThrow()(this.add(id, content))
            } else {
                this.add(id, content)
            }
            return this
        }
        return fut
    }

    /**
    * Append data asynchronously
    *
    * Parameter id-string indicates the index ID
    * Parameter Content-string, index content
    * parameter callback -? callbackfunc, for details about the type of callback function
    * Return value Future<Index>
    */
    public func appendAsync(id: String, content: String, callback!: ?callbackfunc = None): Future<Index> {
        let fut: Future<Index> = spawn {
            if (callback.isSome()) {
                callback.getOrThrow()(this.append(id, content))
            } else {
                this.append(id, content)
            }
            return this
        }
        return fut
    }

    /**
    * Update data asynchronously
    *
    * Parameter id-string indicates the index ID
    * Parameter Content-string, index content
    * parameter callback -? callbackfunc, for details about the type of callback function
    * Return value Future<Index>
    */
    public func updateAsync(id: String, content: String, callback!: ?callbackfunc = None): Future<Index> {
        let fut: Future<Index> = spawn {
            if (callback.isSome()) {
                callback.getOrThrow()(this.update(id, content))
            } else {
                this.update(id, content)
            }
            return this
        }
        return fut
    }

    /**
    * Delete data asynchronously
    *
    * Parameter id-string indicates the index ID
    * parameter callback -? callbackfunc, for details about the type of callback function
    * Return value Future<Index>
    */
    public func removeAsync(id: String, callback!: ?callbackfunc = None): Future<Index> {
        let fut: Future<Index> = spawn {
            if (callback.isSome()) {
                callback.getOrThrow()(this.remove(id))
            } else {
                this.remove(id)
            }
            return this
        }
        return fut
    }

    /**
    * Search data asynchronously
    *
    * parameter callback -? callbacksearchfunc, refer to the specific callback function type
    * Parameter querys-String, default value is null
    * Parameter options-IndexSearchOptions, default value is null construct
    *
    * Return value Future<ArrayList<String>>
    */
    public func searchAsync(callback!: ?callbacksearchfunc = None, querys!: String = "",
        options!: IndexSearchOptions = IndexSearchOptions()): Future<ArrayList<String>> {
        let fut: Future<ArrayList<String>> = spawn {
            let IndexSearchResult: ArrayList<String> = this.search(querys: querys, options: options)
            if (callback.isSome()) {
                callback.getOrThrow()(IndexSearchResult)
                return IndexSearchResult
            } else {
                return IndexSearchResult
            }
        }
        return fut
    }

    /**
    * Import data
    *
    * Parameter key-string, there are four import options, the key value ending in cfg, import optimize data, the key value ending in reg, import fastupdate, register data, import the key value ending in map, import map data, import the key value ending in ctx, Import ctx data,
    * The data-hashmap <String, Any> parameter imports a collection of data stores, where the key represents the id, the unique identifier, and the value represents the stored data corresponding to the id.
    *
    */
    public func importIndex(key: String, data: HashMap<String, Any>): Unit {
        let keys: Array<String> = key.split(".")
        let k: String = keys[keys.size - 1]
        match (k) {
            case "cfg" => this.optimize = ((data.get(key) ?? false) as Bool).getOrThrow()
            case "reg" =>
                this.fastupdate = false
                let tmp = (data[key] as Boxdata).getOrThrow()
                this.register = tmp
            case "map" => 
                this.map = (data[key] as Boxdata).getOrThrow()
            case "ctx" => this.ctx = (data[key] as Boxdata).getOrThrow()
            case _ => ()
        }
    }

    /**
    * Data Export
    *
    * Parameter callback-CallbackExport = (id: String, data: HashMap<String, Any>) -> Unit
    * Returned value Bool type
    */
    public func exportIndex(callback: CallbackExport): Bool {
        return exportIndex("",callback, 0, 0)[0]
    }

    func exportIndex(field: String, callback: CallbackExport, index_doc: Int64, index: Int64): (Bool, HashMap<String, Any>) {
        let perfix: String = if(field.size > 0) {
            "${field}."
        } else {
            ""
        }
        var key: String = ""
        match (index) {
            case 0 =>
                key = "${perfix}reg"
                if (this.fastupdate) {
                    var registerTmp: Boxdata = Boxdata()
                    for ((keys, _) in this.register.map) {
                        registerTmp.map.put(keys, Boxdata())
                    }
                    exportData.put(key, registerTmp)
                } else {
                    exportData.put(key, this.register)
                }
            case 1 =>
                key = "${perfix}cfg"
                if (this.optimize) {
                    exportData.put(key, true)
                } else {
                    exportData.put(key, false)
                }
            case 2 =>
                key = "${perfix}map"
                exportData.put(key, this.map)
            case 3 =>
                key = "${perfix}ctx"
                exportData.put(key, this.ctx)
            case _ =>
                return (false, exportData)
        }
        let (i,v) = (key,exportData)
        callback(i, v)
        return this.exportIndex(field, callback, index_doc, index + 1)
    }
}
public type callbackfunc = (Index) -> Unit
public type callbacksearchfunc = (ArrayList<String>) -> Unit
