/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexsearch4cj

public abstract class IndexInterface {
    public static var cache: ?Any = Option<Any>.None
    public static var matcher: ?Any = Option<Any>.None
    public static var stemmer: ?Any = Option<Any>.None
    public static var filter: ?Any = Option<Any>.None

    public func add(id: Any, content: String): Unit

    public func append(id: Any, content: String): Unit

    public func search(query: Any, limit: Any, options: Any): Array<Any>

    public func update(id: Any, content: String): Unit

    public func remove(id: Any): Unit
}

public abstract class DocumentInterface {

    public static var field: ?Any = Option<Any>.None
    public static var index: ?Any = Option<Any>.None
}
