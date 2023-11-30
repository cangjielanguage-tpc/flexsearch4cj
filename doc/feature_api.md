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

### 3 支持 Index 索引、WorkerIndex 索引、Document 多字段索引搜索

前置条件：NA
场景：
支持 Index 索引、WorkerIndex 索引、Document 多字段索引搜索
约束：cangjie 语言传入的 data 数据使用 json 格式的值进行上下文传递，用于导入或导出
性能： NA
可靠性： NA

#### 3.1 主要接口

#### 3.2 其它接口
    为了实现主功能的工具类接口，不保证这些接口的功能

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
