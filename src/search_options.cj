/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */
package flexSearch4cj

public class SearchOptions <: IndexSearchOptions {

    var _pluck: ?ArrayList<String> = None

    public mut prop pluck: ?ArrayList<String> {
        get() {
            _pluck
        }
        set(v) {
            this._pluck = v
        }
    }

    var _index: ?ArrayList<String> = None
    public mut prop index: ?ArrayList<String> {
        get() {
            _index
        }
        set(v) {
            this._index = v
        }
    }

    var _field: ?ArrayList<String> = None
    public mut prop field: ?ArrayList<String> {
        get() {
            _field
        }
        set(v) {
            this._field = v
        }
    }

    var _tag: ?Array<String> = None
    public mut prop tag: ?Array<String> {
        get() {
            _tag
        }
        set(v) {
            this._tag = v
        }
    }

    var _enrich: ?Bool = None
    public mut prop enrich: ?Bool {
        get() {
            _enrich
        }
        set(v) {
            this._enrich = v
        }
    }

    var _bool: ?String = None
    public mut prop bool: ?String {
        get() {
            _bool
        }
        set(v) {
            this._bool = v
        }
    }

}
