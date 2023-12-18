## flexSearch4cj 库

### 介绍
FlexSearch 是一个快速、零依赖的全文搜索库。 在原始搜索速度方面，FlexSearch 优于每一个搜索库， 并提供灵活的搜索功能，如多字段搜索，语音转换或部分匹配。根据使用的选项，它还提供最高内存效率的索引。 FlexSearch 引入了一种新的评分算法，称为“上下文索引”，基于预先评分的词典字典体系结构，与其他库相比，实际执行的查询速度有大幅度提高。 FlexSearch 还为您提供非阻塞异步处理模型，以通过专用平衡线程并行地对索引执行任何更新或查询。

### 1 支持多种语系编码场景

前置条件：NA
场景：
支持阿拉伯语系、中日韩语系、西里尔语系、拉丁语系四种语系的编码方式
约束：NA 
性能： NA
可靠性： NA

#### 1.1 主要接口

#### 1.2 其它接口
    为了实现主功能的工具类接口，不保证这些接口的功能

#####  ArabicDefault

```cangjie
public class ArabicDefault {
    
    /*
     * 对阿拉伯语系字符集进行编码处理
     * 参数 str - 待编码的字符串
     * 返回值 String - 编码后的字符串
     */
    public func encode(str: String): String

}
```

#####  CjkDefault

```cangjie
public class CjkDefault {
    
    /*
     * 对中日韩语系字符集进行编码处理
     * 参数 str - 待编码的字符串
     * 返回值 String - 编码后的字符串
     */
    public func encode(str: String): String

}
```

#####  LangCyrillic

```cangjie
public class LangCyrillic {
    
    /*
     * 对西里尔语系字符集进行编码处理
     * 参数 str - 待编码的字符串
     * 返回值 String - 编码后的字符串
     */
    public func encode(str: String): String

}
```

#####  LangAdvanced

```cangjie
public class LangAdvanced {
    
    /*
     * 对拉丁语系字符集进行编码处理，可以处理一些特殊的字符，如重音符、变音符、连字符等
     * 参数 str1 - 待编码的字符串
     * 参数 _skip_postprocessing - 是否跳过后处理数据
     * 返回值 String - 编码后的字符串
     */
    public func encode(str1: String, _skip_postprocessing: Bool): String

}
```

#####  LangBalance
```cangjie
public class LangBalance {
    
    /*
     * 对拉丁语系字符集进行编码处理，可以处理一些常见的特殊字符，但不包括一些罕见的字符
     * 参数 str1 - 待编码的字符串
     * 返回值 ArrayList<String> - 编码后的字符串数组集合
     */
    public func encode(str1: String): ArrayList<String>

}
```

#####  LangDefault
```cangjie
public class LangDefault {
    
    /*
     * 对拉丁语系字符集进行编码处理，可以处理大多数的拉丁语系的语言，但不包括一些特殊的字符
     * 参数 str - 待编码的字符串
     * 返回值 ArrayList<String> - 编码后的字符串数组集合
     */
    public func encode(str: String): ArrayList<String>

}
```

#####  LangExtra
```cangjie
public class LangExtra {
    
    /*
     * 对拉丁语系字符集进行编码处理，可以处理更多的特殊字符，但速度会稍慢一些
     * 参数 str1 - 待编码的字符串
     * 返回值 String - 编码后的字符串
     */
    public func encode(str1: String): String

}
```

#####  LangSimple
```cangjie
public class LangSimple {
    
    /*
     * 对拉丁语系字符集进行编码处理，只处理最基本的字符，但准确度会降低一些
     * 参数 str - 待编码的字符串
     * 返回值 ArrayList<String> - 编码后的字符串数组集合
     */
    public func encode(str: String): ArrayList<String>

}
```

#####  Index

```cangjie
public class Index {
    
    /*
     * 对字符串进行操作：规范化、分词、词干提取、去重等，然后返回处理后的单词数组集合
     * 参数 str - 要处理的字符串，可以是任意文本
     * 参数 normalize - 实际传入要替换的字符串或正则表达式，用来规范化字符串，比如去掉标点符号、大小写转换等，传 Bool 类型无论 ture 和 false 都不会进行规范化
     * 参数 split - 用于分割字符串为单词数组，传入 Bool 类型，如果为 true，则同样会分割字符串；反之，不会分割字符串
     * 参数 c - 表示是否要去除字符串中的重复字符
     * 返回值 ArrayList<String> - 解析后的字符串数组集合
     */
    public static func pipeline(str: String, _: Bool, split: Bool, c: Bool): ArrayList<String>

    /*
     * 对字符串进行操作：规范化、分词、词干提取、去重等，然后返回处理后的单词数组集合
     * 参数 str - 要处理的字符串，可以是任意文本
     * 参数 normalize - 传入要替换的字符串集合，用来规范化字符串
     * 参数 split - 用于分割字符串为单词数组，传入 Bool 类型，如果为 true，则同样会分割字符串；反之，不会分割字符串
     * 参数 c - 表示是否要去除字符串中的重复字符
     * 返回值 ArrayList<String> - 解析后的字符串数组集合
     */
    public static func pipeline(str: String, normalize: ?ArrayList<String>, split: Bool, c: Bool): ArrayList<String>

    /*
     * 对字符串进行操作：规范化、分词、词干提取、去重等，然后返回处理后的单词数组集合
     * 参数 str - 要处理的字符串，可以是任意文本
     * 参数 normalize - 传入要替换的正则表达式集合，用来规范化字符串
     * 参数 split - 用于分割字符串为单词数组，传入 Bool 类型，如果为 true，则同样会分割字符串；反之，不会分割字符串
     * 参数 c - 表示是否要去除字符串中的重复字符
     * 返回值 ArrayList<String> - 解析后的字符串数组集合
     */
    public static func pipeline(str: String, normalize: ?ArrayList<Regex>, split: Bool, c: Bool): ArrayList<String>

    /*
     * 对字符串进行操作：规范化、分词、词干提取、去重等，然后返回处理后的单词数组集合
     * 参数 str - 要处理的字符串，可以是任意文本
     * 参数 normalize - 实际传入要替换的字符串或正则表达式，用来规范化字符串，比如去掉标点符号、大小写转换等，传 Bool 类型无论 ture 和 false 都不会进行规范化
     * 参数 split - 用于分割字符串为单词数组
     * 参数 c - 表示是否要去除字符串中的重复字符
     * 返回值 ArrayList<String> - 解析后的字符串数组集合
     */
    public static func pipeline(str: String, _: Bool, split: String, c: Bool): ArrayList<String>

    /*
     * 对字符串进行操作：规范化、分词、词干提取、去重等，然后返回处理后的单词数组集合
     * 参数 str - 要处理的字符串，可以是任意文本
     * 参数 normalize - 传入要替换的正则表达式集合，用来规范化字符串
     * 参数 split - 用于分割字符串为单词数组
     * 参数 c - 表示是否要去除字符串中的重复字符
     * 返回值 ArrayList<String> - 解析后的字符串数组集合
     */
    public static func pipeline(str: String, normalize: ?ArrayList<String>, split: String, c: Bool): ArrayList<String>

    /*
     * 对字符串进行操作：规范化、分词、词干提取、去重等，然后返回处理后的单词数组集合
     * 参数 str - 要处理的字符串，可以是任意文本
     * 参数 normalize - 传入要替换的正则表达式集合，用来规范化字符串
     * 参数 split - 用于分割字符串为单词数组
     * 参数 c - 表示是否要去除字符串中的重复字符
     * 返回值 ArrayList<String> - 解析后的字符串数组集合
     */
    public static func pipeline(str: String, normalize: ?ArrayList<Regex>, split: String, c: Bool): ArrayList<String>

    /*
     * 对字符串进行操作：规范化、分词、词干提取、去重等，然后返回处理后的单词数组集合
     * 参数 str - 要处理的字符串，可以是任意文本
     * 参数 normalize - 实际传入要替换的字符串或正则表达式，用来规范化字符串，比如去掉标点符号、大小写转换等，传 Bool 类型无论 ture 和 false 都不会进行规范化
     * 参数 split - 用于分割字符串为单词数组
     * 参数 c - 表示是否要去除字符串中的重复字符
     * 返回值 ArrayList<String> - 解析后的字符串数组集合
     */
    public static func pipeline(str: String, _: Bool, split: Regex, c: Bool): ArrayList<String>

    /*
     * 对字符串进行操作：规范化、分词、词干提取、去重等，然后返回处理后的单词数组集合
     * 参数 str - 要处理的字符串，可以是任意文本
     * 参数 normalize - 传入要替换的正则表达式集合，用来规范化字符串
     * 参数 split - 用于分割字符串为单词数组
     * 参数 c - 表示是否要去除字符串中的重复字符
     * 返回值 ArrayList<String> - 解析后的字符串数组集合
     */
    public static func pipeline(str: String, normalize: ?ArrayList<String>, split: Regex, c: Bool): ArrayList<String>

    /*
     * 对字符串进行操作：规范化、分词、词干提取、去重等，然后返回处理后的单词数组集合
     * 参数 str - 要处理的字符串，可以是任意文本
     * 参数 normalize - 传入要替换的正则表达式集合，用来规范化字符串
     * 参数 split - 用于分割字符串为单词数组
     * 参数 c - 表示是否要去除字符串中的重复字符
     * 返回值 ArrayList<String> - 解析后的字符串数组集合
     */
    public static func pipeline(str: String, normalize: ?ArrayList<Regex>, split: Regex, c: Bool): ArrayList<String>
    
    /*
     * 对字符串进行规范化
     * 参数 s - 待规范化的字符串
     * 返回值 String - 规范化后的字符串
     */
    public static func normalize(s: String): String 

    /*
     * 创建一个过滤器对象，用于存储一组单词
     * 参数 words - 字符串数组集合
     * 返回值 JsonObject - 存储一组单词与 Json 对象中
     */
    public static func initFilter(words: ArrayList<String>): JsonObject

    /*
     * 初始化一个词干提取器或匹配器，用于对字符串进行词干提取或匹配操作
     * 参数 obj - 包含要进行词干提取或匹配的字符串和对应的替换字符串
     * 参数 is_stemmer - 表示是否是词干提取器，如果是，那么字符串会被匹配为单词的后缀，否则会被匹配为完整的单词
     * 返回值 ArrayList<Any> - 返回初始化后的词干提取器或匹配器
     */
    public static func initStemmerOrMatcher(obj: HashMap<String, String>, is_stemmer: Bool): ArrayList<Any>

    /*
     * 使用一个字符串数组集合对一个字符串进行多次替换，返回替换后的新字符串
     * 参数 str - 要替换的字符串
     * 参数 regexp - 一个字符串数组集合，数组的长度应该是偶数
     * 返回值 ArrayList<Any> - 返回替换后的新字符串
     */
    public static func replace(str: String, regexp: ?ArrayList<String>): String

    /*
     * 使用一个正则表达式数组集合对一个字符串进行多次替换，返回替换后的新字符串
     * 参数 str - 要替换的字符串
     * 参数 regexp - 一个正则表达式数组集合，数组的长度应该是偶数
     * 返回值 ArrayList<Any> - 返回替换后的新字符串
     */
    public static func replace(str: String, regexp: ?ArrayList<Regex>): String

    /*
     * 使用一个正则表达式数组集合和字符串数组集合对一个字符串进行多次替换，返回替换后的新字符串
     * 参数 str - 要替换的字符串
     * 参数 regex - 一个正则表达式数组集合，数组的长度应该是偶数
     * 参数 regexString - 一个字符串数组集合，数组的长度应该是偶数
     * 返回值 ArrayList<Any> - 返回替换后的新字符串
     */
    public static func replace(str: String, regex: ArrayList<Regex>, regexString: ArrayList<String>): String

    /*
     * 创建一个 Regex 实例，修改匹配模式为多行文本模式
     * 参数 str - 正则表达式
     * 返回值 Regex - 返回 Regex 实例
     */
    public static func regex(str: String): Regex

    /*
     * 将一个字符串中的连续重复字符去除，返回一个新的字符串
     * 参数 str - 要处理的字符串
     * 返回值 String - 去重后的新字符串
     */
    public static func collapse(str: String): String

    /*
     * 从一个单词数组中过滤掉一些单词，返回一个新的数组集合
     * 参数 words - 一个数组集合，包含要过滤的单词
     * 参数 map - 包含要过滤掉的单词和对应的值
     * 返回值 Array<String> - 过滤后的字符串数组集合
     */
    public static func filter(words: ArrayList<String>, map: HashMap<String, String>): ArrayList<String>

}
```

#####  Common

```cangjie
public class Common {
    
    /*
     * 解析一个选项值
     * 参数 value - 待解析的 Json 对象
     * 参数 default_value - 如果 value 是 None，要返回的默认值
     * 返回值 String - 返回解析后的结果
     */
    public static func parseOption(value: ?JsonValue, default_value: Bool): String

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

### 2 支持配置多种初始化选项

前置条件：NA
场景：
支持配置多种初始化选项，如 Preset 预配置搜索选项等
约束：cangjie 实现的 options 选项逻辑是Json 格式的值在进行预配置项的判断及设置
性能： NA
可靠性： NA

#### 2.1 主要接口

#### 2.2 其它接口
    为了实现主功能的工具类接口，不保证这些接口的功能

#####  Preset 定义和应用预设的搜索选项

```cangjie
public class Preset {

    /*
     * 根据参数 options 来应用相应的预设选项
     * @param options - 传入一个字符串，直接从 preset 对象中找到对应的选项并返回；如果 options 是一个对象，那么就先检查是否有 preset 属性，如果有，就从 preset 对象中合并对应的选项，然后返回
     *
     * @return 返回设置后的预设搜索选项
     * 
     */
    public static func applyPreset(options: String): JsonValue

    /*
     * 根据参数 options 来应用相应的预设选项
     * @param options - 传入一个 JsonValue 格式的值，先检查是否有 preset 属性，如果有，就从 preset 对象中合并对应的选项，然后返回
     *
     * @return 返回设置后的预设搜索选项
     * 
     */
    public static func applyPreset(options: JsonValue): JsonValue
}
```

##### Global 定义和注册全局的语言和字符集对象，以便在搜索选项中使用

```cangjie
public class Global {

    /*
     * 注册一个字符集对象到 global_charset 中
     * @param name - 表示字符集的名称
     * @param charset - 字符集对象，表示字符集的定义，实质上传入的是本库四种语系的字符集对象
     * 
     */
    public static func registerCharset(name: String, charset: CharsetName): Unit

    /*
     * 注册一种语言到 global_lang 中
     * @param name - 表示语言的名称
     * @param lang - 一种语言，表示语言的定义
     * 
     */
    public static func registerLanguage(name: String, lang: String): Unit
}
```

##### Intersect 实现数组的交集和交并集操作

```cangjie
public class Intersect {

    /*
     * 计算多个数组的交集，即同时出现在所有数组中的元素
     * @param arrays - 三维动态数组，包含了多个要求交集的数组
     * @param limit - 返回结果的最大长度
     * @param offset - 返回结果的偏移量，用于分页
     * @param suggest - 是否返回建议的结果，即出现在部分数组中的元素
     * 
     * @return 返回一个数组，包含了交集的元素，如果有 suggest 参数，还会包含建议的元素
     */
    public static func intersect(arrays: ArrayList<ArrayList<ArrayList<Int64>>>, limit: Int64, offset: Int64, suggest: Bool): ArrayList<Int64>

    /*
     * 计算一个数组和多个数组的交并集，即出现在第一个数组中，并且至少出现在一个其他数组中的元素
     * @param mandatory - 表示必须出现的元素
     * @param arrays - 包含了多个要求交并集的数组
     *
     * @return 返回一个数组，包含了交并集的元素
     */
    public static func intersectUnion(mandatory: ArrayList<Int64>, arrays: ArrayList<ArrayList<Int64>>): ArrayList<Int64>
}
```

### 3 支持 Index 搜索索引、Document 多字段搜索索引搜索

前置条件：NA
场景：
支持 支持 Index 搜索索引、Document 多字段搜索索引搜索
约束：cangjie 语言传入的 data 数据使用 json 格式的值进行上下文传递，可作用于导入或导出
性能： NA
可靠性： NA

#### 3.1 主要接口

##### Document 多字段搜索索引搜索类

```cangjie
public class Document {

    /*
     * Document 的有参构造方法
     * @param options - 构造 document 对象时传入的可选项内容
     */
    public init(options: IndexOptionsForDocumentSearch)

    /*
     * 将文档内容添加到 document 对象中
     * @param content - 待添加的文档内容
     * @param id - 文档标识符，用于唯一地标识文档。id 为命名参数，若不传，则默认 id 为 None；若传入实际 id 值，则将此 id 值作为唯一标识符
     *
     * @return 返回添加了文档内容后的文档对象
     */
    public func add(content: Content, id!: ?String = None): Document

    /*
     * 将文档内容追加到 document 对象中
     * @param content - 待追加的文档内容
     * @param id - 文档标识符，用于唯一地标识文档。id 为命名参数，若不传，则默认 id 为 None；若传入实际 id 值，则将此 id 值作为唯一标识符
     *
     * @return 返回追加了文档内容后的文档对象
     */
    public func append(content: Content, id!: ?String = None): Document

    /*
     * 将文档内容更新到 document 对象中
     * @param content - 待更新的文档内容
     * @param id - 文档标识符，用于唯一地标识文档。id 为命名参数，若不传，则默认 id 为 None；若传入实际 id 值，则将此 id 值作为唯一标识符
     *
     * @return 返回更新了文档内容后的文档对象
     */
    public func update(content: Content, id!: ?String = None): Document

    /*
     * 根据 id 标识符删除 document 对象中的特定文档内容
     * @param id - 文档标识符
     *
     * @return 返回删除特定文档内容后的文档对象
     */
    public func remove(id: String): Document

    /*
     * 在 document 文档中执行搜索操作
     * @param query - 传入要搜索的查询字符串或查询对象。它定义了搜索的条件和模式，query 是命名参数，若不传，则默认为 "" 字符串，查全局；若传入实际值，则按照实际条件或模式来进行搜索
     * @param options - 传入 document 搜索索引可选项，它定义了根据什么选项来搜索文档和最终要返回什么内容
     * 
     * @return ArrayList<ArrayList<String>> 返回查询结果，一个二维的数组集合
     */
    public func search(query!: String = "", options!: SearchOptions = SearchOptions()): ArrayList<ArrayList<String>>

    /*
     * 将文档内容添加到 document 对象中的异步方法
     * @param content - 待添加的文档内容
     * @param callback - 异步回调函数
     * @param id - 文档标识符，用于唯一地标识文档。id 为命名参数，若不传，则默认 id 为 None；若传入实际 id 值，则将此 id 值作为唯一标识符
     *
     */
    public func addASync(content: Content, callback: CallbackFunc, id!: ?String = None): Unit

    /*
     * 将文档内容追加到 document 对象中的异步方法
     * @param content - 待追加的文档内容
     * @param callback - 异步回调函数
     * @param id - 文档标识符，用于唯一地标识文档。id 为命名参数，若不传，则默认 id 为 None；若传入实际 id 值，则将此 id 值作为唯一标识符
     *
     */
    public func appendASync(content: Content, callback: CallbackFunc, id!: ?String = None): Unit {

    /*
     * 将文档内容更新到 document 对象中的异步方法
     * @param content - 待更新的文档内容
     * @param callback - 异步回调函数
     * @param id - 文档标识符，用于唯一地标识文档。id 为命名参数，若不传，则默认 id 为 None；若传入实际 id 值，则将此 id 值作为唯一标识符
     *
     */
    public func updateASync(content: Content, callback: CallbackFunc, id!: ?String = None): Unit

    /*
     * 根据 id 删除 document 中的特定文档内容的异步方法
     * @param id - 文档标识符，用于唯一地标识文档
     * @param callback - 异步回调函数
     *
     */
    public func removeASync(id: String, callback: CallbackFunc): Unit

    /*
     * 在 document 文档中执行搜索操作的异步方法
     * @param callback - 异步回调函数
     * @param query - 传入要搜索的查询字符串或查询对象。它定义了搜索的条件和模式，query 是命名参数，若不传，则默认为 "" 字符串，查全局；若传入实际值，则按照实际条件或模式来进行搜索
     * @param options - 传入 document 搜索索引可选项，它定义了根据什么选项来搜索文档和最终要返回什么内容
     *
     */
    public func searchASync(callback: CallbackSearchFunc, query!: String = "", options!: SearchOptions = SearchOptions()): Unit

    // 异步回调函数，适用于 add、append、update、remove 方法
    public type CallbackFunc = (Document) -> Unit
    // 异步回调函数，适用于 search 方法
    public type CallbackSearchFunc = (ArrayList<ArrayList<String>>) -> Unit
}
```

##### DocumentOptions document 初始化可选项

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

##### SearchOptions document 搜索可选项，继承了 index 的搜索可选项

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

#####  Indexs
    index单字段检索
```cangjie
public class Indexs {
    
    /*
     * 构造 Indexs
     * 参数 option - IndexOptions
     * 参数 _register - 默认值为HashMap<String, ArrayList<ArrayList<String>>>()
     */
    public init(option: ?IndexOptions,_register!: HashMap<String, ArrayList<ArrayList<String>>> = HashMap<String, ArrayList<ArrayList<String>>>())


    /*
     * 添加数据
     * 
     * 参数 id - String
     * 参数 content - Content
     * 
     * 返回值 Indexs - 返回Indexs对象
     */
    public func append(id: String, content: Content): Indexs

    /*
     * 添加数据
     * 
     * 参数 id - String
     * 参数 content - Content
     * 
     * 返回值 Indexs - 返回Indexs对象
     */
    public func add(id: String, content: Content): Indexs

    /*
     * 搜索数据
     * 
     * 参数 querys - String，默认值为空
     * 参数 limits - Int64，默认值为100
     * 参数 options - Option<IndexSearchOptions>，默认值为空构造
     * 
     * 返回值 ArrayList<String> - 返回搜索内容集合
     */
    public func search(querys!: String = "", limits!: Int64 = 100,options!: IndexSearchOptions = IndexSearchOptions()): ArrayList<String>

    /*
     * 判断数据是否存在
     * 
     * 参数 id - String
     * 
     * 返回值 Bool - 返回值，如果是true,数据存在，如果是false,数据不存在
     */
    public func contain(id: String)：Bool

    /*
     * 更新数据
     * 
     * 参数 id - String
     * 参数 content - Content
     * 
     * 返回值 Indexs - 返回Indexs对象
     */
    public func update(id: String, content: Content): Indexs

    /*
     * 删除数据
     * 
     * 参数 id - String
     * 参数 _skip_deletion - 默认值为Option<Bool> = None
     * 
     * 返回值 Indexs - 返回Indexs对象
     */
    public func remove(id: String, _skip_deletion!: Option<Bool> = None): Indexs

    /*
     * 异步添加数据
     * 
     * 参数 id - String
     * 参数 content - Content
     * 参数 callback - callbackfunc= (Indexs)->Unit
     * 返回值 Indexs - 返回Indexs对象
     */
    public func appendAsync(id: String, content: Content, callback:callbackfunc): Unit

    /*
     * 异步添加数据
     * 
     * 参数 id - String
     * 参数 content - Content
     * 参数 callback - callbackfunc= (Indexs)->Unit
     * 
     * 返回值 Indexs - 返回Indexs对象
     */
    public func addAsync(id: String, content: Content, callback:callbackfunc): Unit

    /*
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

    /*
     * 异步判断数据是否存在
     * 
     * 参数 id - String
     * 参数 callback - callbackcontainfunc= (Bool)->Unit
     * 返回值 Bool - 返回值，如果是true,数据存在，如果是false,数据不存在
     */
    public func containAsync(id: String, callback:callbackcontainfunc): Unit

    /*
     * 异步更新数据
     * 
     * 参数 id - String
     * 参数 content - Content
     * 参数 callback - callbackfunc= (Indexs)->Unit
     * 返回值 Indexs - 返回Indexs对象
     */
    public func updateAsync(id: String, content: Content, callback:callbackfunc): Unit

    /*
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

#####  IndexOptions
    数据缓存功能
```Index的配置选项参数
public class IndexOptions {
    
    /*
     * 数据指定类型编码，默认值为 CharsetName.Default
     */
    public mut prop charset: CharsetName 

    /*
     * 缓存类型，默认值为 CacheClass(-1)
     */
    public mut prop cache: CacheClass

    /*
     * 编码默认属性，默认值为 CharsetName.Default.tortl()
     */
    public mut prop rtl: Bool

    /*
     * 数据编码，默认值为 LangDefault.encode，encodefunc = (String)->ArrayList<String>
     */
    public mut prop encode: encodefunc

    /*
     * 数据快速更新，默认值为 true
     */
    public mut prop fastupdate: Bool

    /*
     * 数据最小长度，默认值为 1
     */
    public mut prop minlength: Int64

    /*
     * 数据优化选项，默认值为 true
     */
    public mut prop optimize: Bool

    /*
     * 数据评分，默认值为 9
     */
    public mut prop resolution: Int64

    /*
     * 数据分词，默认值为 "strict"
     */
    public mut prop tokenize: String

    /*
     * 数据字段，默认值为 None
     */
    public mut prop field: ?String

    /*
     * 文本上下文深度，默认值为 1
     */
    public mut prop contextDepth: Int64

    /*
     * 文本评分，默认值为 1
     */
    public mut prop contextResolution: Int64

    /*
     * 数据上下文双向设置，默认值为 true
     */
    public mut prop contextBidirectional: Bool

    /*
     * 数据处理，默认值为 None，boostfunc = (ArrayList<String>, String, Int64) -> Int64
     */
    public mut prop boost: ?boostfunc

}
```

#####  Preset
    基础类型配置
```cangjie
public enum Preset {
    
    MEMORY | PERFORMANCE | MATCH | SCORE | DEFAULT

    /*
     * 获取预定模板
     * 
     * 
     * 返回值 IndexOptions - IndexOptions
     */
    public func get(): IndexOptions

}
```

#####  IndexOptions
    数据缓存功能
```Index的配置选项参数
public class IndexOptions {

    /*
     * 数据查询范围，默认值为 100
     */
    public mut prop limit: Int64

    /*
     * 数据起始位置，默认值为 0
     */
    public mut prop offset: Int64

    /*
     * 数据建议，默认值为 false
     */
    public mut prop suggest: Bool
    
    /*
     * 数据文本，默认值为 false
     *
    public mut prop context: Bool
}   
```

#### 3.2 其它接口
    为了实现主功能的工具类接口，不保证这些接口的功能

#####  CacheClass
    数据缓存功能
```cangjie
public class CacheClass {
    
    /*
     * 构造 CacheClass
     * 参数 limit - Int64
     */
    public init(limit: Int64) 

    /*
     * 搜索缓存数据
     * 
     * 参数 query1 - String
     * 参数 limit - Int64
     * 参数 options - IndexSearchOptions
     * 参数 indexs - Indexs
     * 返回值 ArrayList<String> - 集合
     */
    public func searchCache(query1: String, limit: Int64, options: IndexSearchOptions, indexs: Indexs): ArrayList<String>

    /*
     * 设置缓存数据
     * 
     * 参数 key - String
     * 参数 value - String
     * 
     */
    public func set(key: String,value: String)

    /*
     * 获取缓存数据
     * 
     * 参数 key - String
     * 
     * 返回值 String - value 值 
     */
    public func get(key: String): String

    /*
     * 删除指定缓存数据
     * 
     * 参数 id - String
     * 
     */
    public func del(id: String)
}
```

##### Serialize 用于实现索引和文档的导出和导入功能

```cangjie
public class Serialize {

    /*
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

    /*
     * 用于将导入的数据以 JSON 格式解析并更新到索引中
     * @param String - 导入的数据的类型
     * @param data - 导入的数据
     *
     */
    public func importIndex(key: String, data: ?JsonObject): Unit

    /*
     * 用于将文档的数据以 JSON 格式导出到一个回调函数中
     * @param callback - 用于接收导出的数据
     * @param self - 文档的实例
     * @param field - 文档的字段名
     * @param index_doc - 文档的索引
     * @param index - 导出的步骤
     *
     */
    public func exportDocument(callback: CallBack, self: DocumentInterface, field: String, index_doc: Int64, index: Int64): Unit

    /*
     * 用于将导入的数据以 JSON 格式解析并更新到文档中
     * @param String - 导入的数据的类型
     * @param data - 导入的数据
     *
     */
    public func importDocument(key: String, data: ?JsonObject): Unit
}
```

#####  IndexInterface 索引接口

```cangjie
public abstract class IndexInterface {
    
    /*
     * 向索引中添加一个文档数据
     * 参数 id - 要添加的文档数据的唯一标识符，必须是一个非负整数
     * 参数 content - 要添加的文档数据的内容，必须是一个非空字符串
     */
    public func add(id: Int64, content: String): Unit

    /*
     * 向索引中添加一个文档数据
     * 参数 id - 要添加的文档数据的唯一标识符，必须是一个非空字符串
     * 参数 content - 要添加的文档数据的内容，必须是一个非空字符串
     */
    public func add(id: String, content: String): Unit

    /*
     * 向索引中追加一个文档数据
     * 参数 id - 要添加的文档数据的唯一标识符，必须是一个非负整数
     * 参数 content - 要添加的文档数据的内容，必须是一个非空字符串
     */
    public func append(id: Int64, content: String): Unit

    /*
     * 向索引中追加一个文档数据
     * 参数 id - 要添加的文档数据的唯一标识符，必须是一个非负字符串
     * 参数 content - 要添加的文档数据的内容，必须是一个非空字符串
     */
    public func append(id: String, content: String): Unit

    /*
     * 对索引中的文档数据进行搜索
     * 参数 query - 要搜索的字符串
     * 参数 limit - 要返回的搜索结果的数量，可以是一个非负整数
     * 参数 options - 要使用的搜索选项，可以是一个包含搜索选项的对象
     * 返回值 ArrayList<String> - 返回一个包含搜索结果的数组，每个元素是一个文档数据的唯一标识符
     */
    public func search(query: String, limit: Int64, options: JsonObject): ArrayList<String>

    /*
     * 对索引中的文档数据进行搜索
     * 参数 query - 要搜索的字符串
     * 参数 limit - 要返回的搜索结果的数量，可以是一个包含搜索选项的对象
     * 参数 options - 要使用的搜索选项，可以是一个包含搜索选项的对象
     * 返回值 ArrayList<String> - 返回一个包含搜索结果的数组，每个元素是一个文档数据的唯一标识符
     */
    public func search(query: String, limit: JsonObject, options: JsonObject): ArrayList<String>

    /*
     * 对索引中的文档数据进行搜索
     * 参数 query - 要搜索的包含搜索选项的对象
     * 参数 limit - 要返回的搜索结果的数量，可以是一个非负整数
     * 参数 options - 要使用的搜索选项，可以是一个包含搜索选项的对象
     * 返回值 ArrayList<String> - 返回一个包含搜索结果的数组，每个元素是一个文档数据的唯一标识符
     */
    public func search(query: JsonValue, limit: Int64, options: JsonObject): ArrayList<String>

    /*
     * 对索引中的文档数据进行搜索
     * 参数 query - 要搜索的包含搜索选项的对象
     * 参数 limit - 要返回的搜索结果的数量，可以是一个包含搜索选项的对象
     * 参数 options - 要使用的搜索选项，可以是一个包含搜索选项的对象
     * 返回值 ArrayList<String> - 返回一个包含搜索结果的数组，每个元素是一个文档数据的唯一标识符
     */
    public func search(query: JsonValue, limit: JsonObject, options: JsonObject): ArrayList<String>

    /*
     * 更新索引中的一个文档数据
     * 参数 id - 要更新的文档数据的唯一标识符，必须是一个非负整数
     * 参数 content - 要更新的文档数据的内容，必须是一个非空字符串
     * 
     */
    public func update(id: Int64, content: String): Unit

    /*
     * 更新索引中的一个文档数据
     * 参数 id - 要更新的文档数据的唯一标识符，必须是一个非空字符串
     * 参数 content - 要更新的文档数据的内容，必须是一个非空字符串
     * 
     */
    public func update(id: String, content: String): Unit

    /*
     * 从索引中删除一个文档数据
     * 参数 id - 要删除的文档数据的唯一标识符，必须是一个非负整数
     */
    public func remove(id: Int64): Unit

    /*
     * 从索引中删除一个文档数据
     * 参数 id - 要删除的文档数据的唯一标识符，必须是一个非空字符串
     */
    public func remove(id: String): Unit

    /*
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

    /*
     * 用于将导入的数据以 JSON 格式解析并更新到索引中
     * @param String - 导入的数据的类型
     * @param data - 导入的数据
     *
     */
    public func importIndex(key: String, data: Any): Unit

}
```

#####  DocumentInterface 文档接口

```cangjie
public abstract class DocumentInterface {
    
    /*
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

    /*
     * 用于将导入的数据以 JSON 格式解析并更新到文档中
     * @param String - 导入的数据的类型
     * @param data - 导入的数据
     *
     */
    public func importDocument(key: String, data: Any): Unit

}
```

#####  CallBack 回调函数接口

```cangjie
public interface CallBack {
    
    /*
     * 回调函数的回调方法
     * @param key - 传递的 String 字符串
     * @data JsonValue - 传递给回调函数的 Json 对象
     * 
     * @return 返回一个 Json 对象
     */
    func callBack(key: String, data: JsonValue): ?JsonObject

}
```
