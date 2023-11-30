/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexSearch4cj

from std import collection.*

public abstract class IndexInterface {
    public static var cache: ?HashMap<String, Object> = None
    public static var matcher: ?ArrayList<Regex> = None
    public static var stemmer: ?ArrayList<Regex> = None
    public static var filter: ?HashMap<String, String> = None
    public static var fastupdate: Bool = false
    public static var optimize: Bool = false
    public static var map: JsonObject = JsonObject()
    public static var ctx: JsonObject = JsonObject()
    public static var register: JsonObject = JsonObject()

    public func add(id: Int64, content: String): Unit

    public func add(id: String, content: String): Unit

    public func append(id: Int64, content: String): Unit

    public func append(id: String, content: String): Unit

    public func search(query: String, limit: Int64, options: JsonObject): ArrayList<String>

    public func search(query: String, limit: JsonObject, options: JsonObject): ArrayList<String>

    public func search(query: JsonValue, limit: Int64, options: JsonObject): ArrayList<String>

    public func search(query: JsonValue, limit: JsonObject, options: JsonObject): ArrayList<String>

    public func update(id: Int64, content: String): Unit

    public func update(id: String, content: String): Unit

    public func remove(id: Int64): Unit

    public func remove(id: String): Unit

    public open func export(callback: CallBack, self: IndexInterface, fieldKey: String, index_doc: Int64, index: Int64): Bool {
        return Serialize().exportIndex(callback, self, fieldKey, index_doc, index)
    }

    public func importIndex(key: String, data: Any): Unit
}

public abstract class DocumentInterface {

    public static var field: ArrayList<String> = ArrayList<String>()
    public static var index: HashMap<String, IndexInterface> = HashMap<String, IndexInterface>()
    public static var tagindex: JsonObject = JsonObject()
    public static var store: JsonObject = JsonObject()
    public static var fastupdate: Bool = false
    public static var register: JsonObject = JsonObject()

    public open func export(callback: CallBack, self: DocumentInterface, field: String, index_doc: Int64, index: Int64): Unit {
        Serialize().exportDocument(callback, self, field, index_doc, index)
    }

    public func importDocument(key: String, data: Any): Unit
}

public interface CallBack {
    func callBack(key: String, data: JsonValue): ?JsonObject
}
