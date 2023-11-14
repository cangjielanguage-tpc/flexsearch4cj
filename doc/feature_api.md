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
     * 返回值 Array<String> - 编码后的字符串数组
     */
    public func encode(str1: String): Array<String>

}
```

#####  LangDefault
```cangjie
public class LangDefault {
    
    /*
     * 对拉丁语系字符集进行编码处理，可以处理大多数的拉丁语系的语言，但不包括一些特殊的字符
     * 参数 str1 - 待编码的字符串
     * 返回值 Array<String> - 编码后的字符串数组
     */
    public func encode(str1: String): Array<String>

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
     * 返回值 Array<String> - 编码后的字符串数组
     */
    public func encode(str: String): Array<String>

}
```

#####  Index

```cangjie
public class Index {
    
    /*
     * 解析字符串
     * 参数 str - 待解析的字符串
     * 参数 normalize - 规范化处理
     * 参数 split - 对数据进行分割
     * 参数 c - 解析判断
     * 返回值 Array<String> - 解析后的字符串数组
     */
    public static func pipeline(str: String, normalize: Any, split: Any, c: Bool): Array<String>

    /*
     * 对数据进行规范化
     * 参数 s - 待规范化的字符串
     * 返回值 String - 规范化后的字符串
     */
    public static func normalize(s: String): String 

    /*
     * 数据筛选器
     * 参数 words - 字符串数组
     * 返回值 Any - 筛选后的数据
     */
    public static func init_filter(words: Array<String>): Any

    /*
     * 数据匹配
     * 参数 obj - 数据集合
     * 参数 is_stemmer - 是否进行分析
     * 返回值 Array<String> - 匹配后的字符串数组
     */
    public static func init_stemmer_or_matcher(obj: HashMap<String, String>, is_stemmer: Bool): Array<String>

    /*
     * 字符串的正则匹配及替换
     * 参数 str - 待替换的字符串
     * 参数 regexp - 正则匹配数组
     * 返回值 Any - 正则匹配及替换后的字符串
     */
    public static func replace(str: String, regexp: Array<Any>): String

    /*
     * 创建一个 Regex 实例，修改匹配模式为多行文本模式
     * 参数 str - 正则表达式
     * 返回值 Regex - 返回 Regex 实例
     */
    public static func regex(str: String): Regex

    /*
     * 对字符串进行处理
     * 参数 str - 待处理的字符串
     * 返回值 String - 处理后的字符串
     */
    public static func collapse(str: String): String

    /*
     * 数据的过滤方法
     * 参数 words - 待过滤字符串数组
     * 参数 map - HashMap 数据集合
     * 返回值 Array<String> - 过滤后的字符串数组
     */
    public static func filter(words: Array<String>, map: HashMap<String, String>): Array<String>

}
```

#####  Common

```cangjie
public class Common {
    
    /*
     * 解析选项
     * 参数 value - 解析数据的对象
     * 参数 default_value - 解析的判断
     * 返回值 Any - 解析选项的结果对象
     */
    public static func parse_option(value: ?Any, default_value: Bool): Any

    /*
     * 创建 Any 的数组
     * 参数 count - 数组容量大小
     * 返回值 Array<Any> - 创建后的 Any 数组
     */
    public static func create_object_array(count: Int64): Array<Any> 

    /*
     * 创建 Any 的二维数组
     * 参数 count - 数组容量大小
     * 返回值 Array<Any> - 创建后的 Any 二维数组
     */
    public static func create_arrays(count: Int64): Array<Array<Any>>

    /*
     * 创建 Any 对象
     * 返回值 Any - 返回 Any 对象
     */
    public static func create_object(): Any

    /*
     * 处理合并字符串二维数组
     * 参数 arrays - 字符串二维数组
     * 返回值 Array<String> - 返回一个新的字符串数组
     */
    public static func concat(arrays: Array<Array<String>>): Array<String>

    /*
     * 数组长度减法运算后的结果
     * 参数 a - Any 类型的数组
     * 参数 b - Any 类型的数组
     * 返回值 Int64 - 数组长度减法运算后的结果
     */
    public static func sort_by_length_down(a: Array<Any>, b: Array<Any>): Int64

    /*
     * 判断是否是数组
     * 参数 val - Any 对象
     * 返回值 Bool - 返回是否是数组
     */
    public static func is_array(val: Any): Bool

    /*
     * 判断是否是 String
     * 参数 val - Any 对象
     * 返回值 Bool - 返回是否是 String
     */
    public static func is_string(val: Any): Bool

    /*
     * 判断是否是 Object
     * 参数 val - Any 对象
     * 返回值 Bool - 返回是否是 Object
     */
    public static func is_object(val: Any): Bool

    /*
     * 判断是否是函数
     * 参数 val - Any 对象
     * 返回值 Bool - 返回是否是函数
     */
    public static func is_function(val: Any): Bool
}
```

#####  IndexInterface

```cangjie
public abstract class IndexInterface {
    
    /*
     * 添加数据
     * 参数 id - 添加的对象
     * 参数 content - 添加的内容
     */
    public func add(id: Any, content: String): Unit

    /*
     * 新增数据
     * 参数 id - 添加的对象
     * 参数 content - 添加的内容
     */
    public func append(id: Any, content: String): Unit

    /*
     * 搜索数据
     * 参数 query - 查询的对象
     * 参数 limit - 查询的范围
     * 参数 options - 查询的选项
     * 返回值 Array<Any> - 查询出来的数据集合
     */
    public func search(query: Any, limit: Any, options: Any): Array<Any>

    /*
     * 更新数据
     * 参数 id - 更新数据的对象
     * 参数 content - 更新添加的内容
     * 
     */
    public func update(id: Any, content: String): Unit

    /*
     * 删除数据
     * 参数 id - 数据的对象
     */
    public func remove(id: Any): Unit

}
```
