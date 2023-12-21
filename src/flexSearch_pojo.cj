/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexSearch4cj

public class FlexSearchPojo {

    var _tagindex: HashMap<String, ArrayList<String>> = HashMap<String, ArrayList<String>>()
    public mut prop tagindex: HashMap<String, ArrayList<String>> {
        get() {
            _tagindex
        }
        set(v) {
            this._tagindex = v
        }
    }

    var _register: HashMap<String, ArrayList<ArrayList<String>>> = HashMap<String, ArrayList<ArrayList<String>>>()
    public mut prop register: HashMap<String, ArrayList<ArrayList<String>>> {
        get() {
            _register
        }
        set(v) {
            this._register = v
        }
    }

    var _store: ?HashMap<String, ArrayList<JsonValue>> = None
    public mut prop store: ?HashMap<String, ArrayList<JsonValue>> {
        get() {
            _store
        }
        set(v) {
            this._store = v
        }
    }

    var _opt: ?Bool = None
    public mut prop opt: ?Bool {
        get() {
            _opt
        }
        set(v) {
            this._opt = v
        }
    }

    var _doc: ?Int64 = None
    public mut prop doc: ?Int64 {
        get() {
            _doc
        }
        set(v) {
            this._doc = v
        }
    }

    var _map: Boxdata = Boxdata()
    public mut prop map: Boxdata {
        get() {
            _map
        }
        set(v) {
            this._map = v
        }
    }

    var _ctx: Boxdata = Boxdata()
    public mut prop ctx: Boxdata {
        get() {
            _ctx
        }
        set(v) {
            this._ctx = v
        }
    }
}
