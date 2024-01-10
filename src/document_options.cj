/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexSearch4cj

public class DocumentOptions {
    // The field as id in content, which is a unique identifier, defaults to string id
    var _id: String = "id"
    public mut prop id: String {
        get() {
            _id
        }
        set(v) {
            this._id = v
        }
    }

    // The tag field in content, which defaults to tag[], represents the JsonArray array
    var _tag: String = "tag[]"
    public mut prop tag: String {
        get() {
            _tag
        }
        set(v) {
            this._tag = v
        }
    }

    // Fields in content that are used as indexes, each field uses the context default IndexOptions, which defaults to None
    var _index: ?Array<String> = None
    public mut prop index: ?Array<String> {
        get() {
            _index
        }
        set(v) {
            this._index = v
        }
    }

    // The content field is stored as data. When the details need to be displayed, the output result will contain the content stored in the store. The default value is None
    var _store: ?Array<String> = None
    public mut prop store: ?Array<String> {
        get() {
            _store
        }
        set(v) {
            this._store = v
        }
    }
    // A specific field or field in content, which defaults to None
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
