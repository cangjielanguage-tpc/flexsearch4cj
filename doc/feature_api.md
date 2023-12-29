## flexSearch4cj 库

### 介绍
FlexSearch 是一个快速、零依赖的全文搜索库。 在原始搜索速度方面，FlexSearch 优于每一个搜索库， 并提供灵活的搜索功能，如多字段搜索，语音转换或部分匹配。根据使用的选项，它还提供最高内存效率的索引。 FlexSearch 引入了一种新的评分算法，称为“上下文索引”，基于预先评分的词典字典体系结构，与其他库相比，实际执行的查询速度有大幅度提高。 FlexSearch 还为您提供非阻塞异步处理模型，以通过专用平衡线程并行地对索引执行任何更新或查询。

### 1 多种语言的分词逻辑

前置条件：NA
场景：
    索引字段需分割成短语存入Index
    其流程大致为:
        标准化(normalize) -> 替换(matcher) -> 词缀过滤(stemmer) -> 分词(split) -> 短语组(term[]) -> 过滤(filter)
    LanguageOption 与 CharsetOption 定义了此行为需要的一些可选项
    支持注册自定义Language
    支持注册自定义Charset
约束：NA 
性能： NA
可靠性： NA

#### 1.1 CharsetOptions
定义 分词方法(encode) 文字方向(rtl) 解析模式(tokenize)
支持阿拉伯语系、中日韩语系、西里尔语系、拉丁语系四种语系

```cangjie
/**
 * 用于分词的方法
 */
public type CharsetEncode = (String) -> ArrayList<String>
/**
 * right to 文字方向。一般语言左到右（false），阿拉伯语右到左（true）
 */
public type CharsetRtl = Bool
/**
 * 分词模式 "strict" | "forward" | "reverse" | "full"
 */
public type CharsetTokenize = String


/**
 * 语言选项
 */
public open class CharsetOptions {
    /**
     * 预设拉丁
     */
    public static let Default：CharsetOptions
    /**
     * 预设拉丁简单
     */
    public static let Simple：CharsetOptions
    /**
     * 预设拉丁平衡
     */
    public static let Balance：CharsetOptions
    /**
     * 预设拉丁高级
     */
    public static let Advanced：CharsetOptions
    /**
     * 预设拉丁扩展
     */
    public static let Extra：CharsetOptions
    /**
     * 预设东亚语系
     */
    public static let CjkDefault：CharsetOptions
    /**
     * 预设西里尔
     */
    public static let CyrDefault：CharsetOptions
    /**
     * 预设阿拉伯
     */
    public static let AraDefault：CharsetOptions

    /**
     * 用于自定义CharsetOptions
     */
    public init(encode: CharsetEncode, rtl: CharsetRtl, tokenize: CharsetTokenize) {
        this._encode = encode
        this._rtl = rtl
        this._tokenize = tokenize
    }

    public mut prop encode: CharsetEncode
    public mut prop rtl: CharsetRtl
    public mut prop tokenize: CharsetTokenize
}
```

#### 1.2 LanguageOptions
定义了 matcher（自定义替换） stemmer（词缀替换） filter（停用词过滤）逻辑
支持四种拉丁语系语言 at de en us
```cangjie
/**
 * 用于自定义LanguageOptions
 */
public interface LanguageOptions {
    prop stemmer: HashMap<String, String>
    prop filter: ArrayList<String>
    prop matcher: HashMap<String, String>
}
public class LangAT <: LanguageOptions {
    public prop stemmer: HashMap<String, String>
    public prop filter: ArrayList<String>
    public prop matcher: HashMap<String, String>
}
public class LangDE <: LanguageOptions {
    public prop stemmer: HashMap<String, String>
    public prop filter: ArrayList<String>
    public prop matcher: HashMap<String, String>
}
public class LangEN <: LanguageOptions {
    public prop stemmer: HashMap<String, String>
    public prop filter: ArrayList<String>
    public prop matcher: HashMap<String, String>
}
public class LangUS <: LanguageOptions {
    public prop stemmer: HashMap<String, String>
    public prop filter: ArrayList<String>
    public prop matcher: HashMap<String, String>
}
```



### 2 索引选项

前置条件：NA
场景：
    用于Index的选项
    支持配置多种初始化选项，如 Preset 预配置搜索选项等
约束：cangjie 实现的 options 选项逻辑是Json 格式的值在进行预配置项的判断及设置
性能： NA
可靠性： NA

#### 2.1 IndexOption
```cangjie
// 分词方法
public type EncodeFunc = (String) -> ArrayList<String>
// 评分方法
public type BoostFunc = (ArrayList<String>, String, Int64) -> Float64

/**
 * 索引选项
 *   Context 上下文预设
 *   Charset 分词选项
 *   Language 分词流程 
 */
public open class IndexOptions {
    /**
     * 缓存对象
     **/
    public mut prop cache: CacheClass
    /**
     * right to left, 文字阅读方向
     * 默认 false
     **/
    public mut prop rtl: Bool
    /**
     * 分词方法
     * 默认 CharsetLatinDefault.encode
     **/
    public mut prop encode: EncodeFunc
    /**
     * 分词模式
     * 默认 strict
     **/
    public mut prop tokenize: String
    /**
     * fastupdate
     * 默认 true
     **/
    public mut prop fastupdate: Bool
    /**
     * term最小长度
     * 默认 1
     **/
    public mut prop minlength: Int64
    /**
     * 标准化
     * 默认 true
     **/
    public mut prop optimize: Bool
    /**
     * 最大score
     * 默认 9
     **/
    public mut prop resolution: Int64
    /**
     * 深度（上下文）
     * 默认 1
     **/
    public mut prop contextDepth: Int64
    /**
     * 最大score（上下文）
     * 默认 1
     **/
    public mut prop contextResolution: Int64
    /**
     * 数据上下文双向设置（上下文）
     * 默认 true
     **/
    public mut prop contextBidirectional: Bool
    /**
     * 评分方法
     * 默认 None
     **/
    public mut prop boost: ?BoostFunc
    /**
     * 自定义匹配替换
     * 默认 None
     **/
    public mut prop matcher: ?HashMap<String, String>
    /**
     * 词缀替换
     * 默认 None
     **/
    public mut prop stemmer: ?HashMap<String, String>
    /**
     * stopwords停用词过滤
     * 默认 None
     **/
    public mut prop filter: ?ArrayList<String>

    // BoostFunc 相关系数计算
    public type BoostFunc = (ArrayList<String>, String, Int64) -> Float64
}
```

#### 2.2 IndexOptionsForDocumentSearch
```cangjie
public class IndexOptionsForDocumentSearch <: IndexOptions {
    public mut prop document: ?DocumentOptions
}
```

#### 2.3 Preset 一系列预设的Index选项
用户应通过Preset获取一个Option模板对象，其包含一系列的预设选项，用户可以修改此对象的内容。然后传给Document/Index

```cangjie
public enum Preset {
    MEMORY | PERFORMANCE | MATCH | SCORE | DEFAULT
    /**
     * 获取预设模板的克隆对象
     **/
    public func getIndexOptions(): IndexOptions
    /**
     * 获取预设模板的克隆对象
     **/
    public func getDocumentOptions(): IndexOptionsForDocumentSearch
}
```

### 3 Index 单字段索引搜索

前置条件：NA
场景：
支持 支持 Index 搜索索引
约束：NA
性能： NA
可靠性： NA

#### 3.1 Index
    index单字段检索
```cangjie
public class Index {
    
    /**
     * 构造 Indexs
     * 参数 option - IndexOptions
     * 参数 _register - 默认值为Boxdata
     */
    public init(options: IndexOptions, _register!: Boxdata = Boxdata())

    /**
     * 添加数据
     * 
     * 参数 id - String
     * 参数 content - String
     * 
     * 返回值 Indexs - 返回Index对象
     */
    public func append(id: String, content: String): Index

    /**
     * 添加数据
     * 
     * 参数 id - String
     * 参数 content - String
     * 
     * 返回值 Index - 返回Index对象
     */
    public func add(id: String, content: String): Index

    /**
     * 搜索数据
     * 
     * 参数 querys - String，默认值为空
     * 参数 options - Option<IndexSearchOptions>，默认值为空构造
     * 
     * 返回值 ArrayList<String> - 返回搜索内容集合
     */
    public func search(querys!: String = "", options!: IndexSearchOptions = IndexSearchOptions()): ArrayList<String>

    /**
     * 判断数据是否存在
     * 
     * 参数 id - String
     * 
     * 返回值 Bool - 返回值，如果是true,数据存在，如果是false,数据不存在
     */
    public func contain(id: String)：Bool

    /**
     * 更新数据
     * 
     * 参数 id - String
     * 参数 content - String
     * 
     * 返回值 Index - 返回Index对象
     */
    public func update(id: String, content: String): Index 

    /**
     * 删除数据
     * 
     * 参数 id - String
     * 
     * 返回值 Index - 返回Index对象
     */
    public func remove(id: String): Index 

    /**
     * 异步添加数据
     * 
     * 参数 id - String
     * 参数 content - String
     * 参数 callback - callbackfunc= (Index)->Unit
     * 返回值 Future<Index> 
     */
    public func appendAsync(id: String, content: String, callback!: ?callbackfunc = None): Future<Index>

    /**
     * 异步添加数据
     * 
     * 参数 id - String
     * 参数 content - String
     * 参数 callback - callbackfunc= (Index)->Unit
     * 
     * 返回值 Future<Index> 
     */
    public func addAsync(id: String, content: String, callback!: ?callbackfunc = None): Future<Index>

    /**
     * 异步搜索数据
     * 
     * 参数 callback - callbacksearchfunc= (ArrayList<String>)->Unit
     * 参数 querys - String，默认值为空
     * 参数 options - Option<IndexSearchOptions>，默认值为空构造
     * 
     * 返回值 Future<ArrayList<String>> 
     */
    public func searchAsync(callback!: ?callbacksearchfunc = None, querys!: String = "",
        options!: IndexSearchOptions = IndexSearchOptions()): Future<ArrayList<String>> 

    /**
     * 异步更新数据
     * 
     * 参数 id - String
     * 参数 content - String
     * 参数 callback - callbackfunc= (Index)->Unit
     * 返回值 Future<Index> 
     */
    public func updateAsync(id: String, content: String, callback!: ?callbackfunc = None): Future<Index> 

    /**
     * 异步删除数据
     * 
     * 参数 id - String
     * 参数 callback - callbackfunc= (Index)->Unit
     * 返回值 Future<Index> 
     */
    public func removeAsync(id: String, callback!: ?callbackfunc = None): Future<Index>

    /**
     * 导入数据
     * 
     * 参数 key - String ,有四种导入选项，以cfg结尾的key值，导入optimize数据，以reg结尾的key值，导入fastupdate、register数据，以map结尾的key值，导入map数据，以ctx结尾的key值，导入ctx数据，
     * 参数 data - FlexSearchPojo
     *
     */
    public func importIndex(key: String, data: FlexSearchPojo): Unit

    /**
     * 数据导出
     * 
     * 参数 callback - CallbackExport= (id: String, pojo: FlexSearchPojo) -> Unit
     * 返回值 Bool类型
     */
    public func exportIndex(callback: CallbackExport): Bool

    // 异步回调函数，适用于 add、append、update、remove 方法
    public type callbackfunc = (Index) -> Unit
    // 异步回调函数，适用于 search 方法
    public type callbacksearchfunc = (ArrayList<String>) -> Unit
    
}
```

#### 3.2 IndexSearchOptions
    数据搜索选项参数
```
public class IndexSearchOptions {

    /**
     * 数据查询范围，默认值为 100
     */
    public mut prop limit: Int64

    /**
     * 数据起始位置，默认值为 0
     */
    public mut prop offset: Int64

    /**
     * 数据建议，默认值为 false
     */
    public mut prop suggest: Bool
}   
```

### 4 Document 多字段索引搜索

前置条件：NA
场景：
    支持 Document 多字段搜索索引搜索
约束：cangjie 语言传入的 data 数据使用 JsonValue 格式的值进行上下文传递，可作用于导入或导出
性能： NA
可靠性： NA


#### 4.1 Document 多字段搜索索引搜索类

```cangjie
public class Document {

    /**
     * Document 的有参构造方法
     * @param options - 构造 document 对象时传入的可选项内容
     */
    public init(options: IndexOptionsForDocumentSearch)

    /**
     * 将文档内容添加到 document 对象中
     * @param content - 待添加的文档内容
     * @param id - 文档标识符，用于唯一地标识文档。id 为命名参数，若不传，则默认 id 为 None；若传入实际 id 值，则将此 id 值作为唯一标识符
     *
     * @return 返回添加了文档内容后的文档对象
     */
    public func add(content: Content, id!: ?String = None): Document

    /**
     * 将文档内容追加到 document 对象中
     * @param content - 待追加的文档内容
     * @param id - 文档标识符，用于唯一地标识文档。id 为命名参数，若不传，则默认 id 为 None；若传入实际 id 值，则将此 id 值作为唯一标识符
     *
     * @return 返回追加了文档内容后的文档对象
     */
    public func append(content: Content, id!: ?String = None): Document

    /**
     * 将文档内容更新到 document 对象中
     * @param content - 待更新的文档内容
     * @param id - 文档标识符，用于唯一地标识文档。id 为命名参数，若不传，则默认 id 为 None；若传入实际 id 值，则将此 id 值作为唯一标识符
     *
     * @return 返回更新了文档内容后的文档对象
     */
    public func update(content: Content, id!: ?String = None): Document

    /**
     * 根据 id 标识符删除 document 对象中的特定文档内容
     * @param id - 文档标识符
     *
     * @return 返回删除特定文档内容后的文档对象
     */
    public func remove(id: String): Document

    /**
     * 在 document 文档中执行搜索操作
     * @param query - 传入要搜索的查询字符串或查询对象。它定义了搜索的条件和模式，query 是命名参数，若不传，则默认为 "" 字符串，查全局；若传入实际值，则按照实际条件或模式来进行搜索
     * @param options - 传入 document 搜索索引可选项，它定义了根据什么选项来搜索文档和最终要返回什么内容
     * 
     * @return ArrayList<ArrayList<String>> 返回查询结果，一个二维的数组集合
     */
    public func search(query!: String = "", options!: SearchOptions = SearchOptions()): ArrayList<ArrayList<String>>

    /**
     * 将文档内容添加到 document 对象中的异步方法
     * @param content - 待添加的文档内容
     * @param callback - 异步回调函数，命名参数。若不传，则默认为 None，则不进行回调；若传入实际回调函数，则执行回调函数
     * @param id - 文档标识符，用于唯一地标识文档。id 为命名参数，若不传，则默认 id 为 None；若传入实际 id 值，则将此 id 值作为唯一标识符
     * @return Future<Document>
     */
    public func addAsync(content: Content, callback!: ?CallbackFunc = None, id!: ?String = None): Future<Document>

    /**
     * 将文档内容追加到 document 对象中的异步方法
     * @param content - 待追加的文档内容
     * @param callback - 异步回调函数，命名参数。若不传，则默认为 None，则不进行回调；若传入实际回调函数，则执行回调函数
     * @param id - 文档标识符，用于唯一地标识文档。id 为命名参数，若不传，则默认 id 为 None；若传入实际 id 值，则将此 id 值作为唯一标识符
     * @return Future<Document>
     */
    public func appendAsync(content: Content, callback!: ?CallbackFunc = None, id!: ?String = None): Future<Document>

    /**
     * 将文档内容更新到 document 对象中的异步方法
     * @param content - 待更新的文档内容
     * @param callback - 异步回调函数，命名参数。若不传，则默认为 None，则不进行回调；若传入实际回调函数，则执行回调函数
     * @param id - 文档标识符，用于唯一地标识文档。id 为命名参数，若不传，则默认 id 为 None；若传入实际 id 值，则将此 id 值作为唯一标识符
     * @return Future<Document>
     */
    public func updateAsync(content: Content, callback!: ?CallbackFunc = None, id!: ?String = None): Future<Document>

    /**
     * 根据 id 删除 document 中的特定文档内容的异步方法
     * @param id - 文档标识符，用于唯一地标识文档
     * @param callback - 异步回调函数，命名参数。若不传，则默认为 None，则不进行回调；若传入实际回调函数，则执行回调函数
     * @return Future<Document>
     */
    public func removeAsync(id: String, callback!: ?CallbackFunc = None): Future<Document>

    /**
     * 在 document 文档中执行搜索操作的异步方法
     * @param callback - 异步回调函数
     * @param query - 传入要搜索的查询字符串或查询对象。它定义了搜索的条件和模式，query 是命名参数，若不传，则默认为 "" 字符串，查全局；若传入实际值，则按照实际条件或模式来进行搜索
     * @param options - 传入 document 搜索索引可选项，它定义了根据什么选项来搜索文档和最终要返回什么内容
     * @return Future<ArrayList<ArrayList<String>>>
     */
    public func searchAsync(query!: String = "", callback!: ?CallbackSearchFunc = None, options!: SearchOptions = SearchOptions()): Future<ArrayList<ArrayList<String>>>

    /**
     * 用于 document 文档导出功能
     * @param callback - 回调函数，CallbackExport=(id: String, pojo: FlexSearchPojo) -> Unit
     *
     */
    public func exportDocument(callback: CallbackExport): Unit

    /**
     * 用于 document 文档导入功能
     * @param key - 用于指定要导入的数据类型或字段
     * @param data - 要导入的数据
     *
     */
    public func importDocument(id: String, document: FlexSearchPojo): Unit

    // 异步回调函数，适用于 add、append、update、remove 方法
    public type CallbackFunc = (Document) -> Unit
    // 异步回调函数，适用于 search 方法
    public type CallbackSearchFunc = (ArrayList<ArrayList<String>>) -> Unit
    // 异步导出方法，适用于 export 方法
    public type CallbackExport = (id: String, pojo: FlexSearchPojo) -> Unit
}

public class FlexSearchPojo {
    /**
     * 索引的字段
     * 默认 HashMap<String, ArrayList<String>>()
     **/
    public mut prop tagindex: HashMap<String, ArrayList<String>>
    /**
     * 索引的字段集合
     * 默认 Boxdata()
     **/
    public mut prop register: Boxdata
    /**
     * 数据存储的字段
     * 默认 None
     **/
    public mut prop store: ?HashMap<String, ArrayList<JsonValue>>
    /**
     * 数据优化选项
     * 默认 None
     **/
    public mut prop opt: ?Bool
    /**
     * 数据索引
     * 默认 None
     **/
    public mut prop doc: ?Int64
    /**
     * 数据集合
     * 默认 Boxdata()
     **/
    public mut prop map: Boxdata
    /**
     * 数据集合
     * 默认 Boxdata()
     **/
    public mut prop ctx: Boxdata
}
```

#### 4.2 DocumentOptions document 初始化可选项

```cangjie
public class DocumentOptions {

    // content 中作为 id 的字段，是唯一的标识符，默认值为字符串 id
    public mut prop id: String

    // content中作为 tag 的标签字段，默认值为 tag[] 代表 JsonArray 数组
    public mut prop tag: String

    // content 中作为索引的字段，每个字段使用上下文默认的IndexOptions，默认值为 None
    public mut prop index: ?Array<String>

    // content 中作为数据存储的字段，当需要显示详情时，输出结果会含有 store 中存储的内容，默认值为 None
    public mut prop store: ?Array<String>

    // content 中的一个特定字段或域，默认值为 None
    public mut prop field: ?Array<String>
}
```

#### 4.3 SearchOptions document 搜索可选项，继承了 index 的搜索可选项

```cangjie
public class SearchOptions <: IndexSearchOptions {

    // 用于从查询结果中提取特定字段的方法，输出结果中可能包含多个字段，可以提取其中的任意一个或多个，默认值为 None
    public mut prop pluck: ?ArrayList<String>

    // 存储了 index 索引对象的键值，也就是标识符的数组集合，默认值为 None
    public mut prop index: ?ArrayList<String>

    // 存储了一个或多个特定字段或域，默认值为 None
    public mut prop field: ?ArrayList<String>

    // 存储了一个或多个标签字段，默认值为 None
    public mut prop tag: ?Array<String>

    // 表示输出结果中是否需要详情结果，默认值为 false
    public mut prop enrich: Bool

    // 用于组合多个查询条件的方法，允许创建一个复杂的查询，其中包含多个子查询，默认值为 "or"
    public mut prop bool: String
}
```

### 5 其他
#### 5.1 Intersect 实现数组的交集和交并集操作
```cangjie
public class Intersect {

    /**
     * 计算多个数组的交集，即同时出现在所有数组中的元素
     * @param arrays - 三维动态数组，包含了多个要求交集的数组
     * @param limit - 返回结果的最大长度
     * @param offset - 返回结果的偏移量，用于分页
     * @param suggest - 是否返回建议的结果，即出现在部分数组中的元素
     * 
     * @return ArrayList<String> 返回一个数组，包含了交集的元素，如果有 suggest 参数，还会包含建议的元素
     */
    public static func intersect(arrays: ArrayList<ArrayList<ArrayList<String>>>, limit: Int64, offset: Int64, suggest!: Bool = false): ArrayList<String> 

    /**
     * 计算一个数组和多个数组的交并集，即出现在第一个数组中，并且至少出现在一个其他数组中的元素
     * @param mandatory - ArrayList<String> 表示必须出现的元素
     * @param arrays - ArrayList<ArrayList<String>> 包含了多个要求交并集的数组
     *
     * @return ArrayList<String> 返回一个数组，包含了交并集的元素
     */
    public static func intersectUnion(mandatory: ArrayList<String>, arrays: ArrayList<ArrayList<String>>): ArrayList<String>
}
```

#### 5.2 Common 工具类
```cangjie
public class Common {

     /*
     * 解析一个选项值
     * 参数 value - 类型为?Bool，待解析的值
     * 参数 default_value - 如果 value 是 None，要返回的默认值
     * 返回值 Bool 
     */
    public static func parseOption(value: ?Bool, default_value: Bool): Bool

    /*
     * 创建一个包含指定数量的 Json 对象的数组
     * 参数 count - 数组容量大小，必须是一个非负整数
     * 返回值 ArrayList<JsonObject> - 创建后的 Json 对象数组集合
     */
    public static func createObjectArray(count: Int64): ArrayList<JsonObject>

    /*
     * 创建一个包含指定数量的 Json 对象数组集合的数组集合
     * 参数 count - 数组容量大小，必须是一个非负整数
     * 返回值 ArrayList<ArrayList<JsonObject>> - 创建后的 Json 对象数组集合的数组集合
     */
    public static func createArrays(count: Int64): ArrayList<ArrayList<JsonObject>>
    
    /*
     * 创建一个空的 Json 对象
     * 返回值 JsonObject - 返回 Json 对象
     */
    public static func createObject(): JsonObject
    
    /*
     * 将一个或多个数组集合连接成一个新的数组集合，返回新的数组集合
     * 参数 arrays - 要连接的数组集合，可以是一个或多个数组集合，或者一个包含数组集合的数组集合
     * 返回值 ArrayList<String> - 返回一个新的字符串数组集合
     */
    public static func concat(arrays: ArrayList<ArrayList<String>>): ArrayList<String>
    
    /*
     * 根据字符串的长度降序排序，返回一个数字
     * 参数 a - Any 类型的数组
     * 参数 b - Any 类型的数组
     * 返回值 Int64 - 返回一个数字
     */
    public static func sortByLengthDown(a: ArrayList<String>, b: ArrayList<String>): Int64
    
}
```
