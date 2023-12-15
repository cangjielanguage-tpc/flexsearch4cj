/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexSearch4cj

public class Document {

    private var tree: ArrayList<String>
    private var field: ArrayList<String>
    private var register: HashMap<String, ArrayList<ArrayList<String>>>
    private var fastupdate: Bool = false
    private var key: String = ""
    private var tag: String = ""
    private var tagindex: HashMap<String, ArrayList<String>> = HashMap<String, ArrayList<String>>()
    private var storetree: ?HashMap<Int64, ArrayList<String>> = None
    private var store: ?HashMap<String, ArrayList<JsonValue>> = None
    private var cache: ?CacheClass = None
    private var worker: ?Bool = None
    private var async: ?Bool = None
    private var index: HashMap<String, Indexs> = HashMap<String, Indexs>()

    public init(options: IndexOptionsForDocumentSearch) {
        var document =  match(options.document) {
            case Some(v) => v
            case None => DocumentOptions()
        }
        this.tree =  ArrayList<String>()
        this.field = ArrayList<String>()
        this.register = HashMap<String, ArrayList<ArrayList<String>>>()
        this.key = document.id
        this.fastupdate = Common.parseOption(options.fastupdate, true)
        if (ConfigClass.SUPPORT_STORE) {
            var opt: ?Array<String> = document.store
            if (opt.isSome() && opt != []) {
                this.storetree = HashMap<Int64, ArrayList<String>>()
                this.store = HashMap<String, ArrayList<JsonValue>>()
            }
        }

        if (ConfigClass.SUPPORT_TAGS) {
            this.tag = document.tag
        }
        
        if (ConfigClass.SUPPORT_CACHE) {
            var opt: ?CacheClass = options.cache
            if (opt.isSome()) {
                this.cache = opt
            }
        }

        if (ConfigClass.SUPPORT_WORKER) {
            this.worker = options.worker
        }

        if (ConfigClass.SUPPORT_ASYNC) {
            this.async = false
        }

        this.index = parseDescriptor(options, document)
    }

    private func parseDescriptor(options: IndexOptionsForDocumentSearch, document: DocumentOptions): HashMap<String, Indexs> {
        var index: HashMap<String, Indexs> = HashMap<String, Indexs>()
        var field: Array<String>
        if (document.field.isSome()) {
            if (document.index.isSome()) {
                field = document.index.getOrThrow()
            } else {
                field = document.field.getOrThrow()
            }
        } else {
            if (document.index.isSome()) {
                field = document.index.getOrThrow()
            } else {
                field = Array<String>()
            }
        }
        for (i in 0..field.size) {
            var key = field[i]
            index.put(key, Indexs(options, _register: this.register))
            var realKey = ""
            if (key.contains("[]")) {
                realKey = key.split("[")[0]
            } else {
                realKey = key
            }
            this.tree.insert(i, realKey)
            this.field.insert(i, key)
        }
        if (ConfigClass.SUPPORT_STORE && this.storetree.isSome()) {
            var store: Array<String> = document.store.getOrThrow()
            for (i in 0..store.size) {
                var arrTmp = ArrayList<String>()
                var optArr = store[i].split(":")
                for (x in 0..optArr.size) {
                    arrTmp.append(optArr[x])
                }
                this.storetree.getOrThrow().put(i, arrTmp)
            }
        }
        return index
    }

    private func addIndex(content: Content, tree: ArrayList<String>, pos: Int64, index: Indexs, id: String, key: String, _append: ?Bool): Unit {
        var cont: ?JsonValue = content.asObject().get(key)
        var position = pos
        var k = key
        if (cont.isSome()) {
            if (pos == (tree.size - 1)) {
                if (cont.getOrThrow() is JsonArray) {
                    var jArray = cont.getOrThrow().asArray()
                    for (i in 0..jArray.size()) {
                        index.add(id, jArray[i])
                    }
                    return
                }
                index.add(id, cont.getOrThrow(),  _append,  true)
            } else {
                if (cont.getOrThrow() is JsonArray) {
                    var jArray = cont.getOrThrow().asArray()
                    for (i in 0..jArray.size()) {
                        addIndex(jArray, tree, pos, index, id, i.toString(), _append)
                    }
                } else {
                    position++
                    k = tree[position]
                    addIndex(cont.getOrThrow(), tree, position, index, id, k, _append)
                }
            }
        }
    }

    public func add(content: Content, id!: ?String = None): Document {
        return add(content, id, false)
    }

    private func add(content: Content, id: ?String, _append: Bool): Document {
        var idx: ?String = id
        if (idx.isNone()) {
            if (let Some(v) <- content.asObject().get(this.key)) {
                idx = v.asString().getValue()
            }
        }
        if (idx.isSome() && idx.getOrThrow().size > 0) {
            var idd = idx.getOrThrow()
            if (this.register.contains(idd)) {
                return this.update(content, id: idd)
            }
            for (i in 0..this.field.size) {
                var field: String = this.field[i]
                var tree: String = this.tree[i]
                var treeArr = ArrayList<String>(tree)
                addIndex(content, treeArr, 0, this.index[field], idd, treeArr[0], _append)
            }
            if (ConfigClass.SUPPORT_TAGS) {
                var tagArray: Array<String> = content.deepGetString(this.tag)
                var dupes: HashMap<String, Int64> = HashMap<String, Int64>()
                for (i in 0..tagArray.size) {
                    var tagKey: String = tagArray[i]
                    if (!dupes.contains(tagKey)) {
                        var arr: ArrayList<String>
                        dupes[tagKey] = 1
                        match (this.tagindex.get(tagKey)) {
                            case Some(v) =>
                                arr = v
                            case None =>
                                this.tagindex[tagKey] = ArrayList<String>()
                                arr = this.tagindex[tagKey]
                        }
                        if (_append == false && !arr.contains(idd)) {
                            arr.append(idd)
                            if (this.fastupdate) {
                                var tmp = this.register.get(idd)
                                if (tmp.isNone()) {
                                    this.register[idd] = ArrayList<ArrayList<String>>()
                                    tmp = this.register[idd]
                                }
                                tmp.getOrThrow().append(arr)
                            }
                        }
                    }
                }
            }
            if (ConfigClass.SUPPORT_STORE && this.store.isSome() && !this.store.getOrThrow().contains(idd)) {
                var optJv: ArrayList<JsonValue> = ArrayList<JsonValue>()
                for (i in 0..this.storetree.getOrThrow().size) {
                    var tree = this.storetree.getOrThrow()[i]
                    optJv.append(content.getStoreData(content, tree))
                }
                this.store.getOrThrow().put(idd, optJv)
            }
        }
        return this
    }
    
    public func append(content: Content, id!: ?String = None): Document {
        return this.add(content, id: id)
    }

    public func update(content: Content, id!: ?String = None): Document {
        return this.remove(id).add(content, id: id)
    }

    public func remove(idd: ?String): Document {
        if (idd.isSome()) {
            var id = idd.getOrThrow()
            if (this.register.contains(id)) {
                for (i in 0..this.field.size) {
                    this.index[this.field[i]].remove(id, _skip_deletion: this.worker.isNone())
                    if (this.fastupdate) {
                        break
                    }
                }
                if (ConfigClass.SUPPORT_TAGS) {
                    if (!this.fastupdate) {
                        for ((k, v) in this.tagindex) {
                            var pos: ?Int64 = v.toString().indexOf(id)
                            if (pos.isSome() && pos.getOrThrow() != -1) {
                                if (v.size > 1) {
                                    v.remove(pos.getOrThrow())
                                } else {
                                    this.tagindex.remove(k)
                                }
                            }
                        }
                    }
                }
                if (ConfigClass.SUPPORT_STORE) {
                    this.store.getOrThrow().remove(id)
                }

                this.register.remove(id)
            }
        }
        return this
    }


    public func search(query: String, limit!: Int64 = 100, options!: SearchOptions, _resolve!: ?HashMap<Int64, ArrayList<String>> = None): ArrayList<String> {
        var limits = limit
        var result: ArrayList<String> = ArrayList<String>()
        var result_field: ArrayList<String> = ArrayList<String>()
        var pluck: ?ArrayList<String> = None
        var enrich: ?Bool = None
        var field: ?ArrayList<String> = None
        var tag: ?Array<String> = None
        var bool: ?Bool = None
        var offset: Int64 = 0
        var count: Int64 = 0
        pluck = options.pluck
        if (pluck.isSome()) {
            field = pluck.getOrThrow()
        } else if (options.index.isSome()) {
            field = options.index.getOrThrow()
        } else if (options.field.isSome()) {
            field = options.field.getOrThrow()
        }
        if (ConfigClass.SUPPORT_TAGS && options.tag.isSome()) {
            tag = options.tag.getOrThrow()
        }
        if (ConfigClass.SUPPORT_STORE && this.store.isSome()) {
            enrich = true
        }
        if (options.bool == "and") {
            bool = true
        } else {
            bool = false
        }
        if (tag.isSome()) {
            if (query == "") {
                var res = ""
                for (i in 0..tag.getOrThrow().size) {
                    res = getTag(tag.getOrThrow()[i], limits, offset, enrich)
                    result.insert(result.size, res)
                    count++
                }

                if (res != "") {
                    if (count > 0) {
                        return result
                    } else {
                        return ArrayList<String>()
                    }
                }
            }
        }

        if (field.isNone()) {
            field = this.field
        }

        if (bool.isSome() && ((field.getOrThrow().size > 1 || (tag.isSome() && (tag.getOrThrow().size > 1))))) {
            bool = true
        }

        for (i in 0..field.getOrThrow().size) {
            var len: Int64
            var res = ArrayList<String>()
            var key: String = field.getOrThrow()[i]
            if (_resolve.isSome()) {
                res = _resolve.getOrThrow()[i]
            } else {
                res = this.index[key].search(querys:query, limits:limits, options:options)
            }

            len = res.size
            if (tag.isSome() && len > 0) {
                var opt = ArrayList<ArrayList<String>>()
                opt.append(res)
                var arr: ArrayList<ArrayList<ArrayList<String>>> = ArrayList<ArrayList<ArrayList<String>>>()
                var count: Int64 = 0
                if (bool.isSome()) {
                    arr.insert(0, opt)
                }
                for (y in 0..tag.getOrThrow().size) {
                    var kk: String
                    var rr: ?ArrayList<String>
                    kk = tag.getOrThrow()[y]
                    rr = this.tagindex.get(kk)
                    len = rr.getOrThrow().size
                    if (len > 0) {
                        count++
                        if (bool.isSome()) {
                            arr.insert(arr.size, opt)
                        }
                    }
                }
                if (count > 0) {
                    if (bool.isSome()) {
                        if (limits != 0 && offset != 0) {
                            res = Intersect.intersect(arr, limits, offset)
                        } else {
                            res = Intersect.intersect(arr, 100, 0)
                        }
                    } else {
                        res = Intersect.intersectUnion(res, arr)
                    }
                    len = res.size
                }
            }

            if (len > 0) {
                result_field.insert(count, key)
                result.insert(count, res.toString())
                count++
            } else if (bool.isSome()) {
                return ArrayList<String>()
            }
        }

        if (count == 0) {
            return ArrayList<String>()
        }
        if (pluck.isSome() && (enrich.isNone() || this.store.isNone())) {
            return ArrayList<String>(result[0])
        }
        for (w in 0..result_field.size) {
            var rres: String = result[w]
            if (rres.size > 0) {
                if (enrich.isSome()) {
                    rres = applyEnrich(ArrayList<String>(rres)).toString()
                }
            }
            if (pluck.isSome()) {
                return ArrayList<String>(rres)
            }
            var str = ##"{
                "field": "## + result_field[w] + ##",
                "result": "## + rres + ##"
            }"##
            result.insert(w, str)
        }
        return result
    }

    private func getTag(key: String, limit: Int64, offset: Int64, enrich: ?Bool): String {
        var res: ?ArrayList<String> = this.tagindex.get(key)
        var len: Int64
        if (let Some(v) <- res) {
            len = v.size - offset
        } else {
            len = 0
        }
        if (len > 0) {
            if (len > limit || offset > 0) {
                res = res.getOrThrow()[offset..(offset + limit)]
            }
            if (enrich.isSome()) {
                res = applyEnrich(res.getOrThrow())
            }

            return ##"{
            "tag": "## + key + ##",
            "result": "## + res.getOrThrow().toString() + ##"
            }"##
        }
        return ""
    }

    private func applyEnrich(res: ArrayList<String>): ArrayList<String> {
        var arr = res
        for (x in 0..arr.size) {
            var id = res[x]
            arr[x] = ##"{
                "id":"## + id.toString() + ##"
                "doc": "## + this.store.getOrThrow()[id.toString()].toString() + ##"
            }"##
        }
        return arr
    }

    protected func contain(id: String): Bool {
        return this.register.contains(id)
    }

    protected func get(id: String): ArrayList<JsonValue> {
        return this.store.getOrThrow()[id]
    }

    protected func set(id: String, data: ArrayList<JsonValue>): Document {
        this.store.getOrThrow().put(id, data)
        return this
    }
}
