/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */
package flexSearch4cj

public type IndexArraySearchResult = Array<IndexResultSet>
public class IndexResultSet {
    let field: String
    let result: Array<IndexResultUnit>
    public init(field: String, result: Array<IndexResultUnit>) {
        this.field = field
        this.result = result
    }
}

public class IndexResultUnit {
    let id: Array<String>
    let doc: ?Any
    public init(id: Array<String>, doc: ?Any) {
        this.id = id
        this.doc = doc
    }
}

public open class IndexSearchOptions {
    var _limit: Int64 = 100
    public mut prop limit: Int64 {
        get() {
            _limit
        }
        set(v) {
            this._limit = v
        }
    }

    var _offset: Int64 = 0
    public mut prop offset: Int64 {
        get() {
            _offset
        }
        set(v) {
            this._offset = v
        }
    }

    var _suggest: Bool = false
    public mut prop suggest: Bool {
        get() {
            _suggest
        }
        set(v) {
            this._suggest = v
        }
    }

    var _context: Bool = false
    public mut prop context: Bool {
        get() {
            _context
        }
        set(v) {
            this._context = v
        }
    }
}
