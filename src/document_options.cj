/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexSearch4cj

public class DocumentOptions {
    // content中作为id的字段 默认使用字符串id
    var _id: String = "id"
    public mut prop id: String {
        get() {
            _id
        }
        set(v) {
            this._id = v
        }
    }

    // content中作为tag的字段
    var _tag: String = "tag[]"
    public mut prop tag: String {
        get() {
            _tag
        }
        set(v) {
            this._tag = v
        }
    }

    // content中作为索引的字段 每个字段使用上下文默认的IndexOptions
    var _index: ?Array<String> = None
    public mut prop index: ?Array<String> {
        get() {
            _index
        }
        set(v) {
            this._index = v
        }
    }

    // content中作为数据的字段
    var _store: ?Array<String> = None
    public mut prop store: ?Array<String> {
        get() {
            _store
        }
        set(v) {
            this._store = v
        }
    }

    var _field: ?Array<String> = None
    public mut prop field: ?Array<String> {
        get() {
            _field
        }
        set(v) {
            this._field = v
        }
    }
}

public type DocumentSearchResult = Array<ResultSet>
public class ResultSet {
    let field: String
    let result: Array<ResultUnit>
    public init(field: String, result: Array<ResultUnit>) {
        this.field = field
        this.result = result
    }
}
public class ResultUnit {
    let id: Array<String>
    let doc: ?Any
    public init(id: Array<String>, doc: ?Any) {
        this.id = id
        this.doc = doc
    }
}
