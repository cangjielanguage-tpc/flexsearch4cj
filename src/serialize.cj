/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexSearch4cj

from encoding import json.*

public class Serialize {

    private static func asyncIndex(callback: CallBack, self: IndexInterface, key: String, index_doc: Int64, index: Int64, data: Any): Unit {
        spawn {
            let res = callback.callBack(key, data)
            if (res.isSome()) {
                res.getOrThrow().thenRun({ => 
                    self.export(callback, self, key, index_doc, index + 1)
                })
            } else {
                self.export(callback, self, key, index_doc, index + 1)
            }
        }
    }

    private static func asyncDocument(callback: CallBack, self: DocumentInterface, key: String, index_doc: Int64, index: Int64, data: Any): Unit {
        spawn {
            let res = callback.callBack(key, data)
            if (res.isSome()) {
                res.getOrThrow().thenRun({ =>
                    self.export(callback, self, key, index_doc, index + 1)
                })
            } else {
                self.export(callback, self, key, index_doc, index + 1)
            }
        }
    }

    public func exportIndex(callback: CallBack, self: ?Object, field: String, index_doc: Int64, index: Int64): Bool {
        var key: String
        var data: Any
        match (index) {
            case 0 =>
                key = "reg"
                if (IndexInterface.fastupdate) {
                    data = Common.create_object()
                    for (k in IndexInterface.register.keys()) {
                        (data as HashMap<String, Int64>).getOrThrow().put(k, 1)
                    }
                } else {
                    data = IndexInterface.register
                }
            case 1 =>
                key = "cfg"
                data = Common.create_object()
                (data as HashMap<String, Int64>).getOrThrow().put("doc", 0)
                if (IndexInterface.optimize) {
                    (data as HashMap<String, Int64>).getOrThrow().put("opt", 1)
                } else {
                    (data as HashMap<String, Int64>).getOrThrow().put("opt", 0)
                }
            case 2 =>
                key = "map"
                data = IndexInterface.map
            case 3 =>
                key = "ctx"
                data = IndexInterface.ctx
            case _ =>
                return false
        }
        if (self.isSome() && self.getOrThrow() is IndexInterface) {
            asyncIndex(callback, (self.getOrThrow() as IndexInterface).getOrThrow(), field + "." + key, index_doc, index, data)
        }
        asyncDocument(callback, (self.getOrThrow() as DocumentInterface).getOrThrow(), field + "." + key, index_doc, index, data)
        return true
    }

    public func importIndex(key: String, data: ?Any): Unit {
        var d = data
        var k = key
        if (data.isNone()) {
            return
        }
        if (Common.is_string(d)) {
            d = JsonString((d.getOrThrow() as String).getOrThrow())
        }
        var keys: Array<String> = key.split(".")
        k = keys[keys.size - 1]
        match (k) {
            case "cfg" =>
                let value = (d.getOrThrow() as JsonObject).getOrThrow().get("opt")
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
                IndexInterface.register = (d.getOrThrow() as HashMap<String, Int64>).getOrThrow()
            case "map" =>
                IndexInterface.map = d
            case "ctx" =>
                IndexInterface.ctx = d
            case _ => ()
        }
    }

    public func exportDocument(callback: CallBack, self: Object, field: String, index_doc: Int64, index: Int64): Unit {
        var ind = 0
        var indd = 0
        if (index != 0) {
            ind = index
        }
        if (index_doc != 0) {
            indd = index_doc
        }
        if (indd < (DocumentInterface.field.getOrThrow() as ArrayList<String>).getOrThrow().size) {
            var f: String = (DocumentInterface.field.getOrThrow() as ArrayList<String>).getOrThrow()[indd]
            let idx: IndexInterface = DocumentInterface.index.get(f).getOrThrow()
            spawn {
                var i = index
                var id = index_doc
                var fieldKey: String
                if (index != 0) {
                    fieldKey = field.replace(":", "-")
                } else {
                    fieldKey = ""
                }
                var exportResult: Bool = idx.export(callback, self, fieldKey, index_doc, index)
                i++
                if (!exportResult) {
                    id++
                    i = 1
                    var se = (self as DocumentInterface).getOrThrow()
                    se.export(callback, se, field, index_doc, index)
                }
            }
        } else {
            var key: String
            var data: Any
            match (ind) {
                case 1 =>
                    key = "tag"
                    data = DocumentInterface.tagindex
                case 2 =>
                    key = "store"
                    data = DocumentInterface.store
                case _ =>
                    return
            }
            if (self is IndexInterface) {
                asyncIndex(callback, (self as IndexInterface).getOrThrow(), key, index_doc, index, data)
            } else {
                asyncDocument(callback, (self as DocumentInterface).getOrThrow(), key, index_doc, index, data)
            }
        }
    }

    public func importDocument(key: String, data: ?Any): Unit {
        var d = data
        var k = key
        if (data.isNone()) {
            return
        }
        if (Common.is_string(d)) {
            d = JsonString((d.getOrThrow() as String).getOrThrow())
        }
        match (k) {
            case "tag" =>
                DocumentInterface.tagindex = d
            case "reg" =>
                DocumentInterface.fastupdate = false
                DocumentInterface.register = (d.getOrThrow() as HashMap<String, Int64>).getOrThrow()
                for (i in 0..(DocumentInterface.field.getOrThrow() as ArrayList<String>).getOrThrow().size) {
                    var _: IndexInterface = DocumentInterface.index.get((DocumentInterface.field.getOrThrow() as ArrayList<String>).getOrThrow()[i]).getOrThrow()
                    IndexInterface.register = (d.getOrThrow() as HashMap<String, Int64>).getOrThrow()
                    IndexInterface.fastupdate = false
                }
            case "store" =>
                DocumentInterface.store = d
            case _ =>
                let keys: Array<String> = k.split(".")
                let field: String = keys[0]
                k = keys[1]
                DocumentInterface.index.get(field).getOrThrow().importIndex(k, data)
        }
    }
}
