/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexSearch4cj

public class Document {

    private var tree: ArrayList<String>
    private var field: ArrayList<String>
    private var register: Boxdata
    private var fastupdate: Bool = false
    private var key: String = ""
    private var tag: String = ""
    private var tagindex: HashMap<String, ArrayList<String>> = HashMap<String, ArrayList<String>>()
    private var storetree: ?HashMap<Int64, ArrayList<String>> = None
    private var store: ?HashMap<String, ArrayList<JsonValue>> = None
    private var cache: ?CacheClass = None
    private var index: HashMap<String, Index> = HashMap<String, Index>()
    private var exportData: FlexSearchPojo = FlexSearchPojo()

    public init(options: IndexOptionsForDocumentSearch) {
        var document =  match(options.document) {
            case Some(v) => v
            case None => DocumentOptions()
        }
        this.tree =  ArrayList<String>()
        this.field = ArrayList<String>()
        this.register = Boxdata()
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

        this.index = parseDescriptor(options, document)
    }

    private func parseDescriptor(options: IndexOptionsForDocumentSearch, document: DocumentOptions): HashMap<String, Index> {
        var index: HashMap<String, Index> = HashMap<String, Index>()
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
            index.put(key, Index(options, _register: this.register))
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

    private func addIndex(content: Content, tree: ArrayList<String>, pos: Int64, index: Index, id: String, key: String, _append: ?Bool): Unit {
        var cont: ?JsonValue = content.asObject().get(key)
        var position = pos
        var k = key
        if (cont.isSome()) {
            var contValue: JsonValue = cont.getOrThrow()
            if (position == (tree.size - 1)) {
                if (contValue is JsonArray) {
                    var jArray = contValue.asArray()
                    for (i in 0..jArray.size()) {
                        index.add(id, jArray[i].toString())
                    }
                    return
                }
                index.add(id, contValue.toString(), _append, true)
            } else {
                if (contValue is JsonArray) {
                    var jArray = contValue.asArray()
                    for (i in 0..jArray.size()) {
                        addIndex(jArray, tree, pos, index, id, i.toString(), _append)
                    }
                } else {
                    position++
                    k = tree[position]
                    addIndex(contValue, tree, position, index, id, k, _append)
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
            if (!_append && this.register.contains(idd)) {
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
                        if (_append == false || !arr.contains(idd)) {
                            arr.append(idd)
                            if (this.fastupdate) {
                                var tmp = this.register.getOrDefault(idd){=>Boxdata("")}
                                var temps = Boxdata("")
                                for (i in arr) {
                                    temps.append(Boxdata(i))
                                }
                                tmp.append(temps)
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
        return this.add(content, id, true)
    }

    public func update(content: Content, id!: ?String = None): Document {
        if (id.isNone()) {
            return this.add(content, id: id)
        }
        return this.remove(id.getOrThrow()).add(content, id: id)
    }

    public func remove(id: String): Document {
        if (this.register.contains(id)) {
            for (i in 0..this.field.size) {
                this.index[this.field[i]].remove(id)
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
        return this
    }

    public func search(query!: String = "", options!: SearchOptions = SearchOptions()): ArrayList<ArrayList<String>> {
        return search(HashMap<Int64, ArrayList<String>>(), query, options)
    }

    private func search(_resolve: HashMap<Int64, ArrayList<String>>, query: String, options: SearchOptions): ArrayList<ArrayList<String>> {
        var limit = options.limit
        var pluck: ?ArrayList<String> = options.pluck
        var enrich: Bool = options.enrich
        var field: ?ArrayList<String> = options.field
        var tag: ?Array<String> = options.tag
        var bool: Bool = if (options.bool == "and") { true } else { false }
        var offset: Int64 = options.offset
        var count: Int64 = 0
        var result: ArrayList<ArrayList<String>> = ArrayList<ArrayList<String>>()
        var result_field: ArrayList<String> = ArrayList<String>()
        var result_empty: ArrayList<ArrayList<String>> = ArrayList<ArrayList<String>>()
        if (pluck.isSome()) {
            if (field.isNone()) {
                field = options.pluck
            }
        } else {
            if (options.index.isSome()) {
                if (field.isNone()) {
                    field = options.index
                }
            }
        }
        if (ConfigClass.SUPPORT_STORE && this.store.isSome() && options.enrich == true) {
            enrich = true
        }
        if (tag.isSome()) {
            var tagValue = tag.getOrThrow()
            if (query == "") {
                var res = ""
                for (i in 0..tagValue.size) {
                    res = getTag(tagValue[i], limit, offset, enrich)
                    if (!res.isEmpty()) {
                        result.insert(result.size, ArrayList<String>(res))
                        count++
                    }
                }
                if (count > 0) {
                    return result
                } else {
                    return result_empty
                }
            }
        }
        if (field.isNone()) {
            field = this.field
        }
        if (bool == true) {
            if (((field.getOrThrow().size > 1 || (tag.isSome() && (tag.getOrThrow().size > 1))))) {
                bool = true
            }
        }
        for (i in 0..field.getOrThrow().size) {
            var len: Int64
            var res = ArrayList<String>()
            var key: String = field.getOrThrow()[i]
            if (!_resolve.isEmpty()) {
                res = _resolve[i]
            } else {
                res = this.index[key].search(querys: query,  options: options)
            }
            len = res.size
            if (tag.isSome() && len > 0) {
                var tagV = tag.getOrThrow()
                var arrThree: ArrayList<ArrayList<ArrayList<String>>> = ArrayList<ArrayList<ArrayList<String>>>()
                var arrTwo: ArrayList<ArrayList<String>> = ArrayList<ArrayList<String>>()
                var count: Int64 = 0
                if (bool == true) {
                    var opt = ArrayList<ArrayList<String>>()
                    opt.append(res)
                    arrThree.insert(0, opt)
                }
                for (y in 0..tagV.size) {
                    var kk: String = tagV[y]
                    var rr: ArrayList<String> = this.tagindex[kk]
                    len = rr.size
                    if (len > 0) {
                        count++
                        if (bool == true) {
                            var opt = ArrayList<ArrayList<String>>()
                            opt.append(rr)
                            arrThree.insert(arrThree.size, opt)
                        } else {
                            arrTwo.insert(arrTwo.size, rr)
                        }
                    }
                }
                if (count > 0) {
                    if (bool == true) {
                        res = Intersect.intersect(arrThree, limit, offset)
                    } else {
                        res = Intersect.intersectUnion(res, arrTwo)
                    }
                    len = res.size
                }
            }

            if (len > 0) {
                result_field.insert(count, key)
                result.insert(count, res)
                count++
            } else if (bool == true) {
                return result_empty
            }
        }
        if (count == 0) {
            return result_empty
        }
        if (pluck.isSome() && (enrich == false || this.store.isNone())) {
            var opt: ArrayList<ArrayList<String>> = result_empty
            opt.append(result[0])
            return opt
        }
        for (w in 0..result_field.size) {
            var rres: ArrayList<String> = result[w]
            if (rres.size > 0) {
                if (enrich == true) {
                    rres = applyEnrich(rres)
                }
            }
            if (pluck.isSome()) {
                var opt: ArrayList<ArrayList<String>> = result_empty
                opt.append(rres)
                return opt
            }
            result.set(w, ArrayList<String>(##"{"field":""##+ result_field[w] + ##"","result": "## + rres.toString() + ##"}"##))
        }
        return result
    }

    private func getTag(key: String, limit: Int64, offset: Int64, enrich: Bool): String {
        var res: ?ArrayList<String> = this.tagindex.get(key)
        var len: Int64
        if (let Some(v) <- res) {
            len = v.size - offset
        } else {
            len = 0
        }
        if (len > 0) {
            var rres = res.getOrThrow()
            if (len > limit || offset > 0) {
                rres = rres[offset..(offset + limit)]
            }
            if (enrich == true) {
                rres = applyEnrich(rres)
            }
            return ##"{"tag": ""## + key + ##"","result": "## + rres.toString() + ##"}"##
        }
        return ""
    }

    private func applyEnrich(res: ArrayList<String>): ArrayList<String> {
        var arr = res
        for (x in 0..arr.size) {
            var id = res[x]
            arr[x] = ##"{"id":""## + id.toString() + ##"" "doc": "## + this.store.getOrThrow()[id.toString()].toString() + ##"}"##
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

    public func addAsync(content: Content, callback!: ?CallbackFunc = None, id!: ?String = None): Future<Document> {
        let future: Future<Document> = spawn {
            let res = this.add(content, id: id)
            if (callback.isSome()) {
                callback.getOrThrow()(res)
            }
            return this
        }
        return future
    }

    public func appendAsync(content: Content, callback!: ?CallbackFunc = None, id!: ?String = None): Future<Document> {
        let future: Future<Document> = spawn {
            let res = this.append(content, id: id)
            if (callback.isSome()) {
                callback.getOrThrow()(res)
            }
            return this
        }
        return future
    }

    public func updateAsync(content: Content, callback!: ?CallbackFunc = None, id!: ?String = None): Future<Document> {
        let future: Future<Document> = spawn {
            let res = this.update(content, id: id)
            if (callback.isSome()) {
                callback.getOrThrow()(res)
            }
            return this
        }
        return future
    }

    public func removeAsync(id: String, callback!: ?CallbackFunc = None): Future<Document> {
        let future: Future<Document> = spawn {
            let res = this.remove(id)
            if (callback.isSome()) {
                callback.getOrThrow()(res)
            }
            return this
        }
        return future
    }

    public func searchAsync(query!: String = "", callback!: ?CallbackSearchFunc = None, options!: SearchOptions = SearchOptions()): Future<ArrayList<ArrayList<String>>> {
        let future: Future<ArrayList<ArrayList<String>>> = spawn {
            var res: ArrayList<ArrayList<String>> = this.search(query: query, options: options)
            if (callback.isSome()) {
                callback.getOrThrow()(this.search(query: query, options: options))
            }
            return res
        }
        return future
    }

    public func exportDocument(callback: CallbackExport): Unit {
        return exportDocument("", callback, 0, 0)
    }

    protected func exportDocument(_: String, callback: CallbackExport, index_doc: Int64, index: Int64): Unit {
        if (index_doc < this.field.size) {
            spawn {
                var field: String = this.field[index_doc]
                var idx: Index = this.index[field]
                if (index >= 0) {
                    if (!idx.exportIndex(field.replace(":", "-"),callback, index_doc, index)) {
                        var indoc = index_doc
                        var ind = index
                        indoc++
                        ind = 1
                    }
                } else {
                    if (!idx.exportIndex("",callback, index_doc,index)) {
                        var indoc = index_doc
                        var ind = index
                        indoc++
                        ind = 1
                    }
                }
            }
        } else {
            var key: String
            match (index) {
                case 1 =>
                    key = "tag"
                    exportData.tagindex = this.tagindex
                case 2 =>
                    key = "store"
                    exportData.store = this.store
                case _ =>
                    return
            }
            asyncDocument(callback, key, index_doc, index, exportData).get()
        }
    }

    private func asyncDocument(callback: CallbackExport, key: String, index_doc: Int64, index: Int64, data: FlexSearchPojo): Future<Unit> {
        let future: Future<Unit> = spawn {
            callback(key, data)
            var ind = index
            ind++
            this.exportDocument(key, callback, index_doc, ind)
        }
        return future
    }

    public func importDocument(id: String, document: FlexSearchPojo): Unit {
        var key = id
        match (key) {
            case "tag" =>
                this.tagindex = document.tagindex
            case "reg" =>
                this.fastupdate = false
                this.register = document.register
                var index: Index
                for (i in 0..this.field.size) {
                    index = this.index[this.field[i]]
                    index.register = document.register
                    index.fastupdate = false
                }
            case "store" =>
                this.store = document.store
            case _ =>
                let keys: Array<String> = key.split(".")
                let field: String = keys[0]
                key = keys.get(1) ?? ""
                this.index[field].importIndex(key, document)
        }
    }
}

public type CallbackFunc = (Document) -> Unit
public type CallbackSearchFunc = (ArrayList<ArrayList<String>>) -> Unit
public type CallbackExport = (id: String, pojo: FlexSearchPojo) -> Unit
