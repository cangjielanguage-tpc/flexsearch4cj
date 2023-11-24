/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexSearch4cj

from encoding import json.*

public class Serialize {

    private static func asyncIndex(callback: CallBack, self: IndexInterface, key: String, index_doc: Int64, index: Int64, data: JsonValue): Unit {
        let res: ?JsonObject = callback.callBack(key, data)
        if (res.isSome()) {
            match (res.getOrThrow().get("then")) {
                case Some(_) => spawn {
                    self.export(callback, self, key, index_doc, index + 1)
                }
                case None => ()
            }
        } else {
            self.export(callback, self, key, index_doc, index + 1)
        }
    }

    private static func asyncDocument(callback: CallBack, self: DocumentInterface, key: String, index_doc: Int64, index: Int64, data: JsonValue): Unit {
        let res: ?JsonObject = callback.callBack(key, data)
        if (res.isSome()) {
            match (res.getOrThrow().get("then")) {
                case Some(_) => spawn {
                    self.export(callback, self, key, index_doc, index + 1)
                }
                case None => ()
            }
        } else {
            self.export(callback, self, key, index_doc, index + 1)
        }
    }

    public func exportIndex(callback: CallBack, self: IndexInterface, field: String, index_doc: Int64, index: Int64): Bool {
        var key: String = ""
        var data: JsonObject = JsonObject()
        match (index) {
            case 0 =>
                key = "reg"
                if (IndexInterface.fastupdate) {
                    data = Common.createObject()
                    let ks = IndexInterface.register.getFields().keys()
                    for (k in ks) {
                        data.put(k, JsonValue.fromStr("1"))
                    }
                } else {
                    data = IndexInterface.register
                }
            case 1 =>
                key = "cfg"
                data = Common.createObject()
                data.put("doc", JsonValue.fromStr("0"))
                if (IndexInterface.optimize) {
                    data.put("opt", JsonValue.fromStr("1"))
                } else {
                    data.put("opt", JsonValue.fromStr("0"))
                }
            case 2 =>
                key = "map"
                data = IndexInterface.map
            case 3 =>
                key = "ctx"
                data = IndexInterface.ctx
            case _ => ()
        }
        asyncIndex(callback, self, field + "." + key, index_doc, index, data)
        return true
    }

    public func importIndex(key: String, data: ?JsonObject): Unit {
        var k = key
        if (data.isNone()) {
            return
        }
        let keys: Array<String> = k.split(".")
        k = keys[keys.size - 1]
        match (k) {
            case "cfg" =>
                let value = data.getOrThrow().get("opt")
                match (value) {
                    case Some(v) => 
                        if (v.asInt().getValue() != 0) {
                            IndexInterface.optimize = true
                        } else {
                            IndexInterface.optimize = false
                        }
                    case None =>
                        IndexInterface.optimize = false
                }
            case "reg" =>
                IndexInterface.fastupdate = false
                IndexInterface.register = data.getOrThrow()
            case "map" =>
                IndexInterface.map = data.getOrThrow()
            case "ctx" =>
                IndexInterface.ctx = data.getOrThrow()
            case _ => ()
        }
    }

    public func exportDocument(callback: CallBack, self: DocumentInterface, field: String, index_doc: Int64, index: Int64): Unit {
        var ind = 0
        var indd = 0
        if (index != 0) {
            ind = index
        }
        if (index_doc != 0) {
            indd = index_doc
        }
        if (indd < DocumentInterface.field.size) {
            let f: String = DocumentInterface.field[indd]
            let idx: IndexInterface = DocumentInterface.index.get(f).getOrThrow()
            ind++
            if (!idx.export(callback, idx, field.replace(":", "-"), indd, ind)) {
                indd++
                ind = 1
                if (indd < DocumentInterface.field.size) {
                    self.export(callback, self, field, indd, ind)
                }
            }
        } else {
            var key: String = ""
            var data: JsonObject = JsonObject()
            match (ind) {
                case 1 =>
                    key = "tag"
                    data = DocumentInterface.tagindex
                case 2 =>
                    key = "store"
                    data = DocumentInterface.store
                case _ => return
            }
            asyncDocument(callback, self, key, indd, ind, data)
        }
    }

    public func importDocument(key: String, data: ?JsonObject): Unit {
        var k = key
        if (data.isNone()) {
            return
        }
        match (k) {
            case "tag" =>
                DocumentInterface.tagindex = data.getOrThrow()
            case "reg" =>
                DocumentInterface.fastupdate = false
                DocumentInterface.register = data.getOrThrow()
                var index: IndexInterface
                for (i in 0..DocumentInterface.field.size) {
                    index = DocumentInterface.index.get(DocumentInterface.field[i]).getOrThrow()
                    IndexInterface.register = data.getOrThrow()
                    IndexInterface.fastupdate = false
                }
            case "store" =>
                DocumentInterface.store = data.getOrThrow()
            case _ =>
                let keys: Array<String> = k.split(".")
                let field: String = keys[0]
                k = keys[1]
                DocumentInterface.index.get(field).getOrThrow().importIndex(k, data)
        }
    }
}
