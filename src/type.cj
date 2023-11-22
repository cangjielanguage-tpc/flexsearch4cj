/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexSearch4cj

public abstract class IndexInterface {
    public static var cache: ?Any = Option<Any>.None
    public static var matcher: ?Any = Option<Any>.None
    public static var stemmer: ?Any = Option<Any>.None
    public static var filter: ?Any = Option<Any>.None
    public static var fastupdate: Bool = false
    public static var optimize: Bool = false
    public static var map: ?Any = Option<Any>.None
    public static var ctx: ?Any = Option<Any>.None
    public static var register: HashMap<String, Int64> = HashMap<String, Int64>()

    public func add(id: Any, content: String): Unit

    public func append(id: Any, content: String): Unit

    public func search(query: Any, limit: Any, options: Any): Array<Any>

    public func update(id: Any, content: String): Unit

    public func remove(id: Any): Unit

    public func export(callback: CallBack, self: Object, fieldKey: String, index_doc: Int64, index: Int64): Bool

    public func importIndex(key: String, data: Any): Unit
}

public abstract class DocumentInterface {

    public static var field: ?Any = Option<Any>.None
    public static var index: HashMap<String, IndexInterface> = HashMap<String, IndexInterface>()
    public static var tagindex: ?Any = Option<Any>.None
    public static var store: ?Any = Option<Any>.None
    public static var fastupdate: Bool = false
    public static var register: HashMap<String, Int64> = HashMap<String, Int64>()

    public func export(callback: CallBack, self: Object, field: String, index_doc: Int64, index: Int64): Bool
}

public interface AsyncFuture {
    func thenRun(r: () -> Unit): Bool
}

public interface CallBack {
    func callBack(key: String, data: Any): ?AsyncFuture
}
