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

#### 1.3 注册Charset与Language
仅供注册CharsetOption与LanguageOption
当用于IndexOption时, 需将详细的Option赋值于IndexOption内
```cangjie
public class Global {
    public static let globalLang: HashMap<String, LanguageOptions>
    /**
     * 全局CharsetOption, 已预设支持的key:
     *   latin:simple
     *   latin:simple
     *   latin:balance
     *   latin:advanced
     *   latin:extra
     *   cjk:default
     */
    public static let globalCharset: HashMap<String, CharsetOptions>
    /**
     * 注册Charset
     */
    public static func registerCharset(name: String, charset: CharsetOptions): Unit {
        globalCharset.put(name, charset)
    }
    /**
     * 注册Language
     */
    public static func registerLanguage(name: String, lang: LanguageOptions): Unit {
        globalLang.put(name, lang)
    }
}
```

#### 1.4 提供文本处理的工具方法
```cangjie
// 用于分词
public let regex_whitespace: Regex
// 用于标准化
public let regex_normalize: Regex

/**
 * 对字符串进行操作：规范化、分词、词干提取、去重等，然后返回处理后的单词数组集合
 * 参数 string - 要处理的字符串，可以是任意文本
 * 参数 normalize - 实际传入要替换的字符串或正则表达式，用来规范化字符串，比如去掉标点符号、大小写转换等，正则替换
 * 参数 split - 用于分割字符串为单词数组，正则分割
 * 参数 _collapse - 表示是否要去除字符串中的重复字符
 * 参数 normalizeStr - 实际传入要替换的字符串，用来规范化字符串，比如去掉标点符号、大小写转换等，字符串替换
 * 返回值 ArrayList<String> - 解析后的字符串数组集合
 */
public func pipeline(
    string: String,
    normalize: ?Array<(Regex, String)>,
    split: ?Regex,
    _collapse: Bool,
    normalizeStr!: ?Array<(String, String)> = None
): ArrayList<String>

/**
 * 以regex_normalize规则对字符串进行规范化
 * 参数 str - 待规范化的字符串
 * 返回值 String - 规范化后的字符串
 */
public static func normalize(str: String): String

/**
 * 使用一个字符串数组集合对一个字符串进行多次替换，返回替换后的新字符串
 * 参数 str - 要替换的字符串
 * 参数 regexp - 一个字符串数组集合，数组的长度应该是偶数
 * 返回值 ArrayList<Any> - 返回替换后的新字符串
 */
public func replace(str: String, replaceGroup: Iterable<(String, String)>): String

/**
 * 使用一个正则表达式数组集合对一个字符串进行多次替换，返回替换后的新字符串
 * 参数 str - 要替换的字符串
 * 参数 regexp - 一个正则表达式数组集合，数组的长度应该是偶数
 * 返回值 ArrayList<Any> - 返回替换后的新字符串
 */
public func replace(str: String, replaceGroup: Iterable<(Regex, String)>): String

/**
 * 将一个字符串中的连续重复字符去除，返回一个新的字符串
 * 参数 str - 要处理的字符串
 * 返回值 String - 去重后的新字符串
 */
public static func collapse(str: String): String

/**
 * 从一个单词数组中过滤掉一些单词，返回一个新的数组集合
 * 参数 words - 一个数组集合，待过滤的单词
 * 参数 map - 包含要过滤掉的单词和对应的值
 * 返回值 Array<String> - 过滤后的字符串数组集合
 */
public static func filter(words: ArrayList<String>, map: HashMap<String, Int64>): ArrayList<String>

/**
 * 创建一个 Regex 实例，修改匹配模式为多行文本模式
 * 参数 str - 正则表达式
 * 返回值 Regex - 返回 Regex 实例
 */
public static func regex(str: String): Regex

/**
 * 创建一个过滤器
 * 参数 words - 字符串数组集合
 * 返回值 HashMap<String, Int> - 存储一组单词
 */
public static func initFilter(words: ArrayList<String>): HashMap<String, Int>

/**
 * 初始化一个词干提取器或匹配器，用于替换操作
 * 参数 obj - 包含要进行词干提取或匹配的字符串和对应的替换字符串
 * 参数 is_stemmer - 表示是否是词干提取器，如果是，那么字符串会被匹配为单词的后缀，否则会被匹配为完整的单词
 * 返回值 ArrayList<Any> - 返回初始化后的词干提取器或匹配器
 */
public static func initStemmerOrMatcher(obj: HashMap<String, String>, is_stemmer: Bool): ArrayList<(String, String)>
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

#### 3.1 Indexs
    index单字段检索
```cangjie
public class Indexs {
    
    /**
     * 构造 Indexs
     * 参数 option - IndexOptions
     * 参数 _register - 默认值为HashMap<String, ArrayList<ArrayList<String>>>()
     */
    public init(option: ?IndexOptions,_register!: HashMap<String, ArrayList<ArrayList<String>>> = HashMap<String, ArrayList<ArrayList<String>>>())


    /**
     * 添加数据
     * 
     * 参数 id - String
     * 参数 content - Content
     * 
     * 返回值 Indexs - 返回Indexs对象
     */
    public func append(id: String, content: Content): Indexs

    /**
     * 添加数据
     * 
     * 参数 id - String
     * 参数 content - Content
     * 
     * 返回值 Indexs - 返回Indexs对象
     */
    public func add(id: String, content: Content): Indexs

    /**
     * 搜索数据
     * 
     * 参数 querys - String，默认值为空
     * 参数 limits - Int64，默认值为100
     * 参数 options - Option<IndexSearchOptions>，默认值为空构造
     * 
     * 返回值 ArrayList<String> - 返回搜索内容集合
     */
    public func search(querys!: String = "", limits!: Int64 = 100,options!: IndexSearchOptions = IndexSearchOptions()): ArrayList<String>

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
     * 参数 content - Content
     * 
     * 返回值 Indexs - 返回Indexs对象
     */
    public func update(id: String, content: Content): Indexs

    /**
     * 删除数据
     * 
     * 参数 id - String
     * 参数 _skip_deletion - 默认值为Option<Bool> = None
     * 
     * 返回值 Indexs - 返回Indexs对象
     */
    public func remove(id: String, _skip_deletion!: Option<Bool> = None): Indexs

    /**
     * 异步添加数据
     * 
     * 参数 id - String
     * 参数 content - Content
     * 参数 callback - callbackfunc= (Indexs)->Unit
     * 返回值 Indexs - 返回Indexs对象
     */
    public func appendAsync(id: String, content: Content, callback:callbackfunc): Unit

    /**
     * 异步添加数据
     * 
     * 参数 id - String
     * 参数 content - Content
     * 参数 callback - callbackfunc= (Indexs)->Unit
     * 
     * 返回值 Indexs - 返回Indexs对象
     */
    public func addAsync(id: String, content: Content, callback:callbackfunc): Unit

    /**
     * 异步搜索数据
     * 
     * 参数 callback - callbacksearchfunc= (ArrayList<String>)->Unit
     * 参数 querys - String，默认值为空
     * 参数 limits - Int64，默认值为100
     * 参数 options - Option<IndexSearchOptions>，默认值为空构造
     * 
     * 返回值 ArrayList<String> - 返回搜索内容集合
     */
    public func searchAsync(callback:callbacksearchfunc, querys!: String = "", limits!: Int64 = 100,options!: IndexSearchOptions = IndexSearchOptions()): Unit

    /**
     * 异步判断数据是否存在
     * 
     * 参数 id - String
     * 参数 callback - callbackcontainfunc= (Bool)->Unit
     * 返回值 Bool - 返回值，如果是true,数据存在，如果是false,数据不存在
     */
    public func containAsync(id: String, callback:callbackcontainfunc): Unit

    /**
     * 异步更新数据
     * 
     * 参数 id - String
     * 参数 content - Content
     * 参数 callback - callbackfunc= (Indexs)->Unit
     * 返回值 Indexs - 返回Indexs对象
     */
    public func updateAsync(id: String, content: Content, callback:callbackfunc): Unit

    /**
     * 异步删除数据
     * 
     * 参数 id - String
     * 参数 _skip_deletion - 默认值为Option<Bool> = None
     * 参数 callback - callbackfunc= (Indexs)->Unit
     * 返回值 Indexs - 返回Indexs对象
     */
    public func removeAsync(callback:callbackfunc, id: String, _skip_deletion!: Option<Bool> = None): Unit
    
}
```

#### 3.2 IndexOptions
    数据缓存功能
```Index的配置选项参数
public class IndexOptions {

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
    
    /**
     * 数据文本，默认值为 false
     *
    public mut prop context: Bool
}   
```

#### 3.3 Serialize 用于实现索引和文档的导出和导入功能

```cangjie
public class Serialize {

    /**
     * 用于将索引的数据以 JSON 格式导出到一个回调函数中
     * @param callback - 用于接收导出的数据
     * @param self - 索引的实例
     * @param field - 索引的字段名
     * @param index_doc - 文档的索引
     * @param index - 导出的步骤
     * 
     * @return 返回一个 Bool 值，表示是否导出成功
     */
    public func exportIndex(callback: CallBack, self: IndexInterface, field: String, index_doc: Int64, index: Int64): Bool

    /**
     * 用于将导入的数据以 JSON 格式解析并更新到索引中
     * @param String - 导入的数据的类型
     * @param data - 导入的数据
     *
     */
    public func importIndex(key: String, data: ?JsonObject): Unit

    /**
     * 用于将文档的数据以 JSON 格式导出到一个回调函数中
     * @param callback - 用于接收导出的数据
     * @param self - 文档的实例
     * @param field - 文档的字段名
     * @param index_doc - 文档的索引
     * @param index - 导出的步骤
     *
     */
    public func exportDocument(callback: CallBack, self: DocumentInterface, field: String, index_doc: Int64, index: Int64): Unit

    /**
     * 用于将导入的数据以 JSON 格式解析并更新到文档中
     * @param String - 导入的数据的类型
     * @param data - 导入的数据
     *
     */
    public func importDocument(key: String, data: ?JsonObject): Unit
}
```

#### 3.4 IndexInterface 索引接口

```cangjie
public abstract class IndexInterface {
    
    /**
     * 向索引中添加一个文档数据
     * 参数 id - 要添加的文档数据的唯一标识符，必须是一个非负整数
     * 参数 content - 要添加的文档数据的内容，必须是一个非空字符串
     */
    public func add(id: Int64, content: String): Unit

    /**
     * 向索引中添加一个文档数据
     * 参数 id - 要添加的文档数据的唯一标识符，必须是一个非空字符串
     * 参数 content - 要添加的文档数据的内容，必须是一个非空字符串
     */
    public func add(id: String, content: String): Unit

    /**
     * 向索引中追加一个文档数据
     * 参数 id - 要添加的文档数据的唯一标识符，必须是一个非负整数
     * 参数 content - 要添加的文档数据的内容，必须是一个非空字符串
     */
    public func append(id: Int64, content: String): Unit

    /**
     * 向索引中追加一个文档数据
     * 参数 id - 要添加的文档数据的唯一标识符，必须是一个非负字符串
     * 参数 content - 要添加的文档数据的内容，必须是一个非空字符串
     */
    public func append(id: String, content: String): Unit

    /**
     * 对索引中的文档数据进行搜索
     * 参数 query - 要搜索的字符串
     * 参数 limit - 要返回的搜索结果的数量，可以是一个非负整数
     * 参数 options - 要使用的搜索选项，可以是一个包含搜索选项的对象
     * 返回值 ArrayList<String> - 返回一个包含搜索结果的数组，每个元素是一个文档数据的唯一标识符
     */
    public func search(query: String, limit: Int64, options: JsonObject): ArrayList<String>

    /**
     * 对索引中的文档数据进行搜索
     * 参数 query - 要搜索的字符串
     * 参数 limit - 要返回的搜索结果的数量，可以是一个包含搜索选项的对象
     * 参数 options - 要使用的搜索选项，可以是一个包含搜索选项的对象
     * 返回值 ArrayList<String> - 返回一个包含搜索结果的数组，每个元素是一个文档数据的唯一标识符
     */
    public func search(query: String, limit: JsonObject, options: JsonObject): ArrayList<String>

    /**
     * 对索引中的文档数据进行搜索
     * 参数 query - 要搜索的包含搜索选项的对象
     * 参数 limit - 要返回的搜索结果的数量，可以是一个非负整数
     * 参数 options - 要使用的搜索选项，可以是一个包含搜索选项的对象
     * 返回值 ArrayList<String> - 返回一个包含搜索结果的数组，每个元素是一个文档数据的唯一标识符
     */
    public func search(query: JsonValue, limit: Int64, options: JsonObject): ArrayList<String>

    /**
     * 对索引中的文档数据进行搜索
     * 参数 query - 要搜索的包含搜索选项的对象
     * 参数 limit - 要返回的搜索结果的数量，可以是一个包含搜索选项的对象
     * 参数 options - 要使用的搜索选项，可以是一个包含搜索选项的对象
     * 返回值 ArrayList<String> - 返回一个包含搜索结果的数组，每个元素是一个文档数据的唯一标识符
     */
    public func search(query: JsonValue, limit: JsonObject, options: JsonObject): ArrayList<String>

    /**
     * 更新索引中的一个文档数据
     * 参数 id - 要更新的文档数据的唯一标识符，必须是一个非负整数
     * 参数 content - 要更新的文档数据的内容，必须是一个非空字符串
     * 
     */
    public func update(id: Int64, content: String): Unit

    /**
     * 更新索引中的一个文档数据
     * 参数 id - 要更新的文档数据的唯一标识符，必须是一个非空字符串
     * 参数 content - 要更新的文档数据的内容，必须是一个非空字符串
     * 
     */
    public func update(id: String, content: String): Unit

    /**
     * 从索引中删除一个文档数据
     * 参数 id - 要删除的文档数据的唯一标识符，必须是一个非负整数
     */
    public func remove(id: Int64): Unit

    /**
     * 从索引中删除一个文档数据
     * 参数 id - 要删除的文档数据的唯一标识符，必须是一个非空字符串
     */
    public func remove(id: String): Unit

    /**
     * 用于将索引的数据以 JSON 格式导出到一个回调函数中
     * @param callback - 用于接收导出的数据
     * @param self - 索引的实例
     * @param fieldKey - 索引的字段名
     * @param index_doc - 文档的索引
     * @param index - 导出的步骤
     * 
     * @return 返回一个 Bool 值，表示是否导出成功
     */
    public open func export(callback: CallBack, self: IndexInterface, fieldKey: String, index_doc: Int64, index: Int64): Bool

    /**
     * 用于将导入的数据以 JSON 格式解析并更新到索引中
     * @param String - 导入的数据的类型
     * @param data - 导入的数据
     *
     */
    public func importIndex(key: String, data: Any): Unit

}
```

#### 3.5 CallBack 回调函数接口

```cangjie
public interface CallBack {
    
    /**
     * 回调函数的回调方法
     * @param key - 传递的 String 字符串
     * @data JsonValue - 传递给回调函数的 Json 对象
     * 
     * @return 返回一个 Json 对象
     */
    func callBack(key: String, data: JsonValue): ?JsonObject

}
```


### 4 Document选项
前置条件：NA
场景：
    Document选项
约束：cangjie 语言传入的 data 数据使用 JsonValue 格式的值进行上下文传递，可作用于导入或导出
性能： NA
可靠性： NA

### 5 Document 多字段索引搜索

前置条件：NA
场景：
    支持 Document 多字段搜索索引搜索
约束：cangjie 语言传入的 data 数据使用 JsonValue 格式的值进行上下文传递，可作用于导入或导出
性能： NA
可靠性： NA


#### 5.1 Document 多字段搜索索引搜索类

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
     *
     */
    public func addASync(content: Content, callback!: ?CallbackFunc = None, id!: ?String = None): Unit

    /**
     * 将文档内容追加到 document 对象中的异步方法
     * @param content - 待追加的文档内容
     * @param callback - 异步回调函数，命名参数。若不传，则默认为 None，则不进行回调；若传入实际回调函数，则执行回调函数
     * @param id - 文档标识符，用于唯一地标识文档。id 为命名参数，若不传，则默认 id 为 None；若传入实际 id 值，则将此 id 值作为唯一标识符
     *
     */
    public func appendASync(content: Content, callback!: ?CallbackFunc = None, id!: ?String = None): Unit

    /**
     * 将文档内容更新到 document 对象中的异步方法
     * @param content - 待更新的文档内容
     * @param callback - 异步回调函数，命名参数。若不传，则默认为 None，则不进行回调；若传入实际回调函数，则执行回调函数
     * @param id - 文档标识符，用于唯一地标识文档。id 为命名参数，若不传，则默认 id 为 None；若传入实际 id 值，则将此 id 值作为唯一标识符
     *
     */
    public func updateASync(content: Content, callback!: ?CallbackFunc = None, id!: ?String = None): Unit

    /**
     * 根据 id 删除 document 中的特定文档内容的异步方法
     * @param id - 文档标识符，用于唯一地标识文档
     * @param callback - 异步回调函数，命名参数。若不传，则默认为 None，则不进行回调；若传入实际回调函数，则执行回调函数
     *
     */
    public func removeASync(id: String, callback!: ?CallbackFunc): Unit

    /**
     * 在 document 文档中执行搜索操作的异步方法
     * @param callback - 异步回调函数
     * @param query - 传入要搜索的查询字符串或查询对象。它定义了搜索的条件和模式，query 是命名参数，若不传，则默认为 "" 字符串，查全局；若传入实际值，则按照实际条件或模式来进行搜索
     * @param options - 传入 document 搜索索引可选项，它定义了根据什么选项来搜索文档和最终要返回什么内容
     *
     */
    public func searchASync(query!: String = "", callback!: ?CallbackSearchFunc, options!: SearchOptions = SearchOptions()): Unit

    /**
     * 用于 document 文档导出功能
     * @param callback - 回调函数，当导出完成或发生错误时会被调用
     * @param index_doc - 一个索引或计数器，用于跟踪当前正在导出的文档，命名参数，默认值为 0
     * @param index - 另一个索引或计数器，用于选择要导出的字段或数据类型，命名参数，默认值为 0
     *
     */
    public func exportDocument(_: String, callback: CallbackExport, index_doc!: Int64 = 0, index!: Int64 = 0): Unit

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
```

#### 5.2 DocumentOptions document 初始化可选项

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

#### 5.3 SearchOptions document 搜索可选项，继承了 index 的搜索可选项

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

#### 5.4 DocumentInterface 文档接口

```cangjie
public abstract class DocumentInterface {
    
    /**
     * 用于将文档的数据以 JSON 格式导出到一个回调函数中
     * @param callback - 用于接收导出的数据
     * @param self - 文档的实例
     * @param field - 文档的字段名
     * @param index_doc - 文档的索引
     * @param index - 导出的步骤
     * 
     * @return 返回一个 Bool 值，表示是否导出成功
     */
    public open func export(callback: CallBack, self: DocumentInterface, field: String, index_doc: Int64, index: Int64): Unit

    /**
     * 用于将导入的数据以 JSON 格式解析并更新到文档中
     * @param String - 导入的数据的类型
     * @param data - 导入的数据
     *
     */
    public func importDocument(key: String, data: Any): Unit

}
```

### 6 其他
#### 6.1 Intersect 实现数组的交集和交并集操作
```cangjie
public class Intersect {

    /**
     * 计算多个数组的交集，即同时出现在所有数组中的元素
     * @param arrays - 三维动态数组，包含了多个要求交集的数组
     * @param limit - 返回结果的最大长度
     * @param offset - 返回结果的偏移量，用于分页
     * @param suggest - 是否返回建议的结果，即出现在部分数组中的元素
     * 
     * @return 返回一个数组，包含了交集的元素，如果有 suggest 参数，还会包含建议的元素
     */
    public static func intersect(arrays: ArrayList<ArrayList<ArrayList<Int64>>>, limit: Int64, offset: Int64, suggest: Bool): ArrayList<Int64>

    /**
     * 计算一个数组和多个数组的交并集，即出现在第一个数组中，并且至少出现在一个其他数组中的元素
     * @param mandatory - 表示必须出现的元素
     * @param arrays - 包含了多个要求交并集的数组
     *
     * @return 返回一个数组，包含了交并集的元素
     */
    public static func intersectUnion(mandatory: ArrayList<Int64>, arrays: ArrayList<ArrayList<Int64>>): ArrayList<Int64>
}
```
