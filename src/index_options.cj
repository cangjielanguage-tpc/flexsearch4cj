/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */
package flexSearch4cj

from encoding import json.*

public open class IndexOptions {
    var _charset: ?CharsetName = None
    public mut prop charset: ?CharsetName {
        get() {
            _charset
        }
        set(v) {
            this._charset = v
        }
    }

    var _cache: ?CacheClass = None
    public mut prop cache: ?CacheClass {
        get() {
            _cache
        }
        set(v) {
            this._cache = v
        }
    }

    var _lang: ?String = None
    public mut prop lang: ?String {
        get() {
            _lang
        }
        set(v) {
            this._lang = v
        }
    }

    var _rtl: ?Bool = None
    public mut prop rtl: ?Bool {
        get() {
            _rtl
        }
        set(v) {
            this._rtl = v
        }
    }

    var _encode: ?encodefunc = None
    public mut prop encode: ?encodefunc {
        get() {
            _encode
        }
        set(v) {
            this._encode = v
        }
    }

    var _fastupdate: ?Bool = None
    public mut prop fastupdate: ?Bool {
        get() {
            _fastupdate
        }
        set(v) {
            this._fastupdate = v
        }
    }

    var _minlength: ?Int64 = None
    public mut prop minlength: ?Int64 {
        get() {
            _minlength
        }
        set(v) {
            this._minlength = v
        }
    }

    var _optimize: ?Bool = None
    public mut prop optimize: ?Bool {
        get() {
            _optimize
        }
        set(v) {
            this._optimize = v
        }
    }

    var _resolution: ?Int64 = None
    public mut prop resolution: ?Int64 {
        get() {
            _resolution
        }
        set(v) {
            this._resolution = v
        }
    }

    var _tokenize: ?String = None
    public mut prop tokenize: ?String {
        get() {
            _tokenize
        }
        set(v) {
            this._tokenize = v
        }
    }

    var _field: ?String = None
    public mut prop field: ?String {
        get() {
            _field
        }
        set(v) {
            this._field = v
        }
    }

    var _contextDepth: ?Int64 = None
    public mut prop contextDepth: ?Int64 {
        get() {
            _contextDepth
        }
        set(v) {
            this._contextDepth = v
        }
    }

    var _contextResolution: ?Int64 = None
    public mut prop contextResolution: ?Int64 {
        get() {
            _contextResolution
        }
        set(v) {
            this._contextResolution = v
        }
    }

    var _contextBidirectional: ?Bool = None
    public mut prop contextBidirectional: ?Bool {
        get() {
            _contextBidirectional
        }
        set(v) {
            this._contextBidirectional = v
        }
    }

    var _boost: ?boostfunc = None
    public mut prop boost: ?boostfunc {
        get() {
            _boost
        }
        set(v) {
            this._boost = v
        }
    }

    func clone(): IndexOptions {
        let opt = IndexOptions()
        opt.charset = charset
        opt.fastupdate = fastupdate
        opt.minlength = minlength
        opt.optimize = optimize
        opt.resolution = resolution
        opt.tokenize = tokenize
        opt.field = field
        opt.contextDepth = contextDepth
        opt.contextResolution = contextResolution
        opt.contextBidirectional = contextBidirectional
        opt
    }
}

let memoryOption: IndexOptions = {
     =>
    let opt = IndexOptions()
    opt.charset = CharsetName.Extra
    opt.resolution = 3
    opt.minlength = 4
    opt.fastupdate = false
    opt
}()

let performanceOption: IndexOptions = {
     =>
    let opt = IndexOptions()
    opt.resolution = 3
    opt.minlength = 3
    opt.optimize = false
    opt.contextDepth = 2
    opt.contextResolution = 1
    opt
}()

let matchOption: IndexOptions = {
     =>
    let opt = IndexOptions()
    opt.charset = CharsetName.Extra
    opt.tokenize = "reverse"
    opt
}()

let scoreOption: IndexOptions = {
     =>
    let opt = IndexOptions()
    opt.charset = CharsetName.Advanced
    opt.resolution = 20
    opt.minlength = 3
    opt.contextDepth = 3
    opt.contextResolution = 9
    opt
}()

let defaultOption: IndexOptions = {
     => IndexOptions()
}()

public enum Preset {
    MEMORY | PERFORMANCE | MATCH | SCORE | DEFAULT

    public func get(): IndexOptions {
        match (this) {
            case MEMORY => memoryOption.clone()
            case PERFORMANCE => performanceOption.clone()
            case MATCH => matchOption.clone()
            case SCORE => scoreOption.clone()
            case DEFAULT => defaultOption.clone()
        }
    }
}

public class IndexOptionsForDocumentSearch <: IndexOptions {
    var _worker: ?Bool = None
    public mut prop worker: ?Bool {
        get() {
            _worker
        }
        set(v) {
            this._worker = v
        }
    }

    var _document: ?DocumentOptions = None
    public mut prop document: ?DocumentOptions {
        get() {
            _document
        }
        set(v) {
            this._document = v
        }
    }
}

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

    var _query: ?String = None
    public mut prop query: ?String {
        get() {
            _query
        }
        set(v) {
            this._query = v
        }
    }
    var _limit: ?Int64 = None
    public mut prop limit: ?Int64 {
        get() {
            _limit
        }
        set(v) {
            this._limit = v
        }
    }

    var _offset: ?Int64 = None
    public mut prop offset: ?Int64 {
        get() {
            _offset
        }
        set(v) {
            this._offset = v
        }
    }

    var _suggest: ?Bool = None
    public mut prop suggest: ?Bool {
        get() {
            _suggest
        }
        set(v) {
            this._suggest = v
        }
    }

    var _context: ?Bool = None
    public mut prop context: ?Bool {
        get() {
            _context
        }
        set(v) {
            this._context = v
        }
    }
}

public type encodefunc = (String)->ArrayList<String>
public type boostfunc = (ArrayList<String>, String, Int64) -> Int64
