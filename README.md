<div align="center">
<h1>flexSearch4cj</h1>
</div>

<p align="center">
<img alt="" src="https://img.shields.io/badge/release-v0.0.1-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/build-pass-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjc-v0.46.2-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjcov-85.3%25-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/project-open-brightgreen" style="display: inline-block;" />
</p>

## 介绍

本项目基于开源鸿蒙库 https://gitee.com/openharmony-tpc/flexsearch-ohos

FlexSearch 是一个快速、零依赖的全文搜索库。 在原始搜索速度方面，FlexSearch 优于每一个搜索库， 并提供灵活的搜索功能，如多字段搜索，语音转换或部分匹配。根据使用的选项，它还提供最高内存效率的索引。 FlexSearch 引入了一种新的评分算法，称为“上下文索引”，基于预先评分的词典字典体系结构，与其他库相比，实际执行的查询速度有大幅度提高。 FlexSearch 还为您提供非阻塞异步处理模型，以通过专用平衡线程并行地对索引执行任何更新或查询。

### 特性

- 🚀 支持多种语系编码场景
- 🚀 支持配置多种初始化选项
- 🚀 支持 Index 索引、Document 多字段索引搜索

### 源码目录

```shell
.
├── CHANGELOG.md
├── doc
├── LICENSE
├── module.json
├── module-lock.json
├── README.md
├── README.OpenSource
├── src
│   ├── boxdata.cj                   内部数据容器
│   ├── cache.cj                     cache
│   ├── charset_arabic_default.cj    阿拉伯语言选项
│   ├── charset_cjk_default.cj       中日韩语言选项
│   ├── charset_cyrillic_default.cj  西里尔语言选项
│   ├── charset_latin_advanced.cj    拉丁语言选项
│   ├── charset_latin_balance.cj     拉丁语言选项
│   ├── charset_latin_default.cj     拉丁语言选项
│   ├── charset_latin_extra.cj       拉丁语言选项
│   ├── charset_latin_simple.cj      拉丁语言选项
│   ├── charset_options.cj           语言选项
│   ├── common.cj                    工具
│   ├── config.cj                    选项配置文件
│   ├── content.cj                   document数据结构
│   ├── document.cj                  Document     
│   ├── document_options.cj          Document             
│   ├── document_search_options.cj   Document                    
│   ├── flexSearch_pojo.cj           导入导出数据对象
│   ├── index.cj                     IndexAPI
│   ├── index_options.cj             Index选项
│   ├── index_result.cj              Index搜索结果
│   ├── intersect.cj                 SearchOptions中suggest的处理逻辑
│   ├── lang.cj                      语言预处理
│   ├── lang_at.cj                   语言预处理奥地利
│   ├── lang_de.cj                   语言预处理德语
│   ├── lang_en.cj                   语言预处理英语
│   ├── lang_us.cj                   语言预处理英语
│   └── type.cj                      类型注释
└── test
    ├── DOC                          文档示例
    ├── HLT                          HLT用例
    └── LLT                          LLT自测用例
```

- `DOC` 存放本库使用文档
- `src` 是库源码目录
- `test` 是存放测试用例的文件夹，含有 DOC 功能示例、FUZZ 测试用例、HLT 测试用例、LLT 自测用例

### 接口说明

主要是核心类和成员函数说明,详情见 [API](./doc/feature_api.md)

## <img alt="" src="./doc/assets/readme-icon-compile.png" style="display: inline-block;" width=3%/> 使用说明

### 编译构建

#### linux环境编译

编译描述和具体shell命令

```shell
cjpm build
```

#### Windows环境编译

编译描述和具体cmd命令

```cmd
cjpm build
```

### 执行用例
编译用例并执行，步骤如下：

#### 1. 进入 test/ 目录下创建 tmp 文件夹，然后编译测试用例
```shell
cd test/
mkdir tmp
cjc -O2 --import-path xxxxx/build/release -L xxxxx/build/release/flexsearch4cj -l flexsearch4cj_flexsearch4cj test/LLT/test_latin01.cj -o test/tmp/test_latin01.cj.out --test
```

##### 1.1 具体说明

- cjc命令, -O2表示开启优化
```shell
cjc -O2
```
- --import-path 导入 flexsearch4cj 库编译出来的库文件地址, 注意地址最后有".."
- xxx 代表自己的工作目录，应替换成自己的实际工作目录
- -L 导入库文件的完整路径
- 导入多个库,每个库都需要--import-path和 -L

```shell
--import-path xxxxx/build/release -L xxxxx/build/release/flexsearch4cj -l flexsearch4cj_flexsearch4cj
```
- -l 要导入的具体的包, 用"库名_包名",一般库文件生成时是"lib库名_包名.后缀"的格式
- 导入一个库中有多个包时,用多个 -l

- 测试用例的完整路径和用例中引入文件的完整路径
- -o 用例编译后输出的位置和名称, .out结尾, 一般使用"用例名称.out"
- --test 用例编译命令结尾
```shell
test/LLT/test_latin01.cj -o test/tmp/test_latin01.cj.out --test
```

#### 2. 把编译好的文件复制到 .out 文件下(test/tmp/) 
- 把build/release/flexsearch4cj 目录中的文件都复制到 .out 文件位置(test/tmp/ 中)

#### 3. 进入到.out文件位置，执行用例
- 进入到.out文件位置执行用例
```shell
cd test/tmp
```
- windows系统打开cmd,输入.out文件完整名称即可执行
```shell
test_latin01.cj.out
```
- Linux系统使用 ./.out文件完整名称
```shell
./test_latin01.cj.out
```

### 功能示例

#### document 文档搜索索引

##### document add 添加文档功能示例

```cangjie
from flexSearch4cj import flexSearch4cj.*
from std import unittest.*
from std import unittest.testmacro.*
from std import collection.*
from encoding import json.*

main() {
    var doc = DocumentTestAddReadme()
    doc.execute()
    doc.printResult()
    return 0
}

@Test
public class DocumentTestAddReadme {
    var jv: JsonValue = JsonValue.fromStr(
      ##"{
        "id":"id0",
        "tag":["tag1","tag2","tag3"],
        "str1":"val1",
        "arr2":["v21","v22","v23"],
        "arr3":[
          {"k3":"v31","k311":"v311"},
          {"k3":"v32"},
          {"k3":"v33"}
        ],
        "obj4":{
          "k41":"v41",
          "k42":"v42",
          "obj43":{
            "obj431":"v431",
            "obj432":"v432",
            "obj433":"v433"
          }
        }
      }"##)

    @TestCase
    public func test01(): Unit {
        var flag = 0
        var documentOption = DocumentOptions()
        documentOption.id = "id"
        documentOption.tag = "tag[]"
        documentOption.index = ["str1","arr2[]"]
        documentOption.store = ["arr3[]:k3","obj4:obj43:obj433"]
        var search = IndexOptionsForDocumentSearch()
        search.document = documentOption
        var d: Document = Document(search)
        try {
          d.add(jv)
        } catch(e: Exception) {
          flag = 1
        }
        @Assert(flag, 0)
    }
}
```

执行结果如下：
```shell
[ PASSED ] CASE: testDocumentAdd01
```

##### document append 追加文档功能示例

```cangjie
from flexSearch4cj import flexSearch4cj.*
from std import unittest.*
from std import unittest.testmacro.*
from std import collection.*
from encoding import json.*

main() {
    var doc = DocumentTestAppendReadme()
    doc.execute()
    doc.printResult()
    return 0
    return 0
}

@Test
public class DocumentTestAppendReadme {
    var jv: JsonValue = JsonValue.fromStr(
      ##"{
        "id":"id0",
        "tag":["tag1","tag2","tag3"],
        "str1":"val1",
        "arr2":["v21","v22","v23"],
        "arr3":[
          {"k3":"v31","k311":"v311"},
          {"k3":"v32"},
          {"k3":"v33"}
        ],
        "obj4":{
          "k41":"v41",
          "k42":"v42",
          "obj43":{
            "obj431":"v431",
            "obj432":"v432",
            "obj433":"v433"
          }
        }
      }"##)

    var jvAppend: JsonValue = JsonValue.fromStr(
      ##"{
        "tag":["tag4"],
        "str1":"val2",
        "arr2":["v223"]
      }"##)

    @TestCase
    public func testDocumentAppend01(): Unit {
        var flag = 0
        var documentOption = DocumentOptions()
        documentOption.id = "id"
        documentOption.tag = "tag[]"
        documentOption.index = ["str1","arr2[]"]
        documentOption.store = ["arr3[]:k3","obj4:obj43:obj433"]
        var search = IndexOptionsForDocumentSearch()
        search.document = documentOption
        var d: Document = Document(search)
        try {
          d.add(jv)
          d.append(jvAppend, id: "id")
        } catch(e: Exception) {
          flag = 1
        }
        @Assert(flag, 0)
    }
}
```

执行结果如下：
```shell
[ PASSED ] CASE: testDocumentAppend01
```

##### document update 更新文档功能示例

```cangjie
from flexSearch4cj import flexSearch4cj.*
from std import unittest.*
from std import unittest.testmacro.*
from std import collection.*
from encoding import json.*

main() {
    var doc = DocumentTestUpdateReadme()
    doc.execute()
    doc.printResult()
    return 0
}

@Test
public class DocumentTestUpdateReadme {
    var jv: JsonValue = JsonValue.fromStr(
      ##"{
        "id":"id0",
        "tag":["tag1","tag2","tag3"],
        "str1":"val1",
        "arr2":["v21","v22","v23"],
        "arr3":[
          {"k3":"v31","k311":"v311"},
          {"k3":"v32"},
          {"k3":"v33"}
        ],
        "obj4":{
          "k41":"v41",
          "k42":"v42",
          "obj43":{
            "obj431":"v431",
            "obj432":"v432",
            "obj433":"v433"
          }
        }
      }"##)

    var jvUpdate: JsonValue = JsonValue.fromStr(
      ##"{
        "tag":["tag4"],
        "str1":"val2",
        "arr2":["v223"]
      }"##)

    @TestCase
    public func testDocumentUpdate01(): Unit {
        var flag = 0
        var documentOption = DocumentOptions()
        documentOption.id = "id"
        documentOption.tag = "tag[]"
        documentOption.index = ["str1","arr2[]"]
        documentOption.store = ["arr3[]:k3","obj4:obj43:obj433"]
        var search = IndexOptionsForDocumentSearch()
        search.document = documentOption
        var d: Document = Document(search)
        try {
          d.add(jv)
          d.update(jvUpdate, id: "id01")
        } catch(e: Exception) {
          flag = 1
        }
        @Assert(flag, 0)
    }
}
```

执行结果如下：
```shell
[ PASSED ] CASE: testDocumentUpdate01
```

##### document remove 删除文档功能示例

```cangjie
from flexSearch4cj import flexSearch4cj.*
from std import unittest.*
from std import unittest.testmacro.*
from std import collection.*
from encoding import json.*

main() {
    var doc = DocumentTestRemoveReadme()
    doc.execute()
    doc.printResult()
    return 0
}

@Test
public class DocumentTestRemoveReadme {
    var jv: JsonValue = JsonValue.fromStr(
      ##"{
        "id":"id0",
        "tag":["tag1","tag2","tag3"],
        "str1":"val1",
        "arr2":["v21","v22","v23"],
        "arr3":[
          {"k3":"v31","k311":"v311"},
          {"k3":"v32"},
          {"k3":"v33"}
        ],
        "obj4":{
          "k41":"v41",
          "k42":"v42",
          "obj43":{
            "obj431":"v431",
            "obj432":"v432",
            "obj433":"v433"
          }
        }
      }"##)

    @TestCase
    public func testDocumentRemove01(): Unit {
        var flag = 0
        var documentOption = DocumentOptions()
        documentOption.id = "id"
        documentOption.tag = "tag[]"
        documentOption.index = ["str1","arr2[]"]
        documentOption.store = ["arr3[]:k3","obj4:obj43:obj433"]
        var search = IndexOptionsForDocumentSearch()
        search.document = documentOption
        var d: Document = Document(search)
        try {
          d.add(jv)
          d.remove("id0")
        } catch(e: Exception) {
          flag = 1
        }
        @Assert(flag, 0)
    }
}
```

执行结果如下：
```shell
[ PASSED ] CASE: testDocumentRemove01
```

##### document search 搜索文档功能示例

```cangjie
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from flexSearch4cj import flexSearch4cj.*
from std import unittest.*
from std import unittest.testmacro.*
from std import collection.*
from encoding import json.*

main() {
    var doc = DocumentTestSearchReadme()
    doc.execute()
    doc.printResult()
    return 0
}

@Test
public class DocumentTestSearchReadme {

    @TestCase
    func testDocumentSearch01(): Unit {
        var document = getSource()
        var searchOption=SearchOptions()
        searchOption.index=ArrayList<String>(["title","content"])
        document.search(query:"房地产",options:searchOption)
    }
}

public func getDocumentOption():DocumentOptions{
    var option_Document=DocumentOptions()
    option_Document.id="url"
    option_Document.tag="tag"
    option_Document.index=Array<String>(["title", "content"])
    option_Document.store=Array<String>(["url", "title"])
    return option_Document
}


public func getDocumentOptionDefault(): IndexOptionsForDocumentSearch{
    var option_Document_Index=Preset.DEFAULT.getDocumentOptions()
    option_Document_Index.tokenize="strict"
    option_Document_Index.resolution=9
    option_Document_Index.contextDepth = 1
    option_Document_Index.optimize=true
    option_Document_Index.encode=CharsetOptions.CjkDefault.encode
    option_Document_Index.document=getDocumentOption()
    return option_Document_Index
}

public func getSource(): Document {
    var d: Document = Document(getDocumentOptionDefault())
    var source = getDocData()
    for (s in source) {
      d.add(s)
    }
    return d
}

public func getDocData():Array<JsonObject>{
  var data01=JsonObject(HashMap<String,JsonValue>([("url",JsonString("url1")),
                                                   ("tag",JsonString("房地产")),
                                                   ("title",JsonString("外卖小房地产哥7万元小城买房")),
                                                   ("content",JsonString("房地产一年前，李某在流浪吧详述了自己前往买房的经历，相比于一线城市的天价，5万一套房的叙说令一夜爆火。于是很多流浪的人也携带几万块现金，去往该地试图终结自己的流浪生涯"))
                                                  ]))
  var data02=JsonObject(HashMap<String,JsonValue>([("url",JsonString("url2")),
                                                   ("tag",JsonString("疫情")),
                                                   ("title",JsonString("一对母子入境某地确诊")),
                                                   ("content",JsonString("陈某，女，31岁，无业，入境前半年一直在某地区房地产居住生活，以居家为主，2-3天外出买菜一次。7月17日凌晨出现咽痛，无发热等其他症状..."))
                                                  ]))
  var data03=JsonObject(HashMap<String,JsonValue>([("url",JsonString("url3")),
                                                   ("tag",JsonString("民生")),
                                                   ("title",JsonString("暴雨内涝")),
                                                   ("content",JsonString("某地区多地出现暴雨到大暴雨，清江水位房地产暴涨，恩施城区内涝严重，民众财产受损。图为群众清理道路淤泥"))
                                                  ]))
  var data04=JsonObject(HashMap<String,JsonValue>([("url",JsonString("url4")),
                                                   ("tag",JsonString("房产")),
                                                   ("title",JsonString("楼市新数据：金九不再 四季度或持续降温")),
                                                   ("content",JsonString("周三公布的70个大中城市房价数据显示，一、二线房地产城市新建 ... 在3季度金融数据新闻发布会上还表示，部分金融机构对融资惯例规则存在..."))
                                                  ]))
  var data05=JsonObject(HashMap<String,JsonValue>([("url",JsonString("url5")),
                                                   ("tag",JsonString("经济")),
                                                   ("title",JsonString("经济走向")),
                                                   ("content",JsonString("把脉经济走向. By Reuters Staff. 2 Min Read."))
                                                  ]))
  var data06=JsonObject(HashMap<String,JsonValue>([("url",JsonString("url6")),
                                                   ("tag",JsonString("疫情")),
                                                   ("title",JsonString("疫情波及8省份！加强针什么时候能打？疾控专家提醒冬季疫情 ...")),
                                                   ("content",JsonString("大象新闻消息，仅三天时间，已经 ... 10月18日，当地新增房地产本土确诊病例6例，无症状感染者1..."))
                                                  ]))
  var data07=JsonObject(HashMap<String,JsonValue>([("url",JsonString("url7")),
                                                   ("tag",JsonString("疫情")),
                                                   ("title",JsonString("新冠疫情：变种病毒在引发关注议会报告以应对 ...")),
                                                   ("content",JsonString("消息人士向房地产有线电视新闻网记者透露，可能很快就会推荐40岁或40岁以上、此前曾接种过莫德纳或辉瑞疫苗的人员接种第三剂疫苗。"))
                                                  ]))
  var data08=JsonObject(HashMap<String,JsonValue>([("url",JsonString("url8")),
                                                   ("tag",JsonString("房产")),
                                                   ("title",JsonString("新闻8点见丨一周内两度公开谈事件，释放哪些信息？_ ...")),
                                                   ("content",JsonString("一家房地产公司，目前的主要风险是到期债务未能偿还，部分工地停工，已预售的房产按时交付有不确定性。总体而言，风险是个案风险。 易纲称，..."))
                                                  ]))
  var data09=JsonObject(HashMap<String,JsonValue>([("url",JsonString("url9")),
                                                   ("tag",JsonString("房产")),
                                                   ("title",JsonString("征收房地产税计划试点城市")),
                                                   ("content",JsonString("... 在房地产中；房地产价值的...。"))
                                                  ]))
  var data10=JsonObject(HashMap<String,JsonValue>([("url",JsonString("url10")),
                                                   ("tag",JsonString("房产")),
                                                   ("title",JsonString("中国房地产发展")),
                                                   ("content",JsonString("土地供应方面，保障住房..."))
                                                  ]))
  var data11=JsonObject(HashMap<String,JsonValue>([("url",JsonString("url11")),
                                                   ("tag",JsonString("民生")),
                                                   ("title",JsonString("人才引进来技术留下来（一线探民生）--新闻报道")),
                                                   ("content",JsonString("近年来，加强人才引进与培养：根据产业发展需求搭建平台，有针对性地引入高层次人才；在医疗、教育等民生领域进行组团式帮..."))
                                                  ]))
  return Array<JsonObject>([data01,data02,data03,data04,data05,data06,data07,data08,data09,data10,data11])
}
```

执行结果如下：
```shell
[ PASSED ] CASE: testDocumentSearch01
```

#### Index 搜索索引

##### Index add 添加数据功能示例

```cangjie
from flexSearch4cj import flexSearch4cj.*
from std import unittest.*
from std import unittest.testmacro.*
from std import collection.*
from encoding import json.*

main() {
    var doc = IndexTestAddReadme()
    doc.testIndexAdd01()
    return 0
}

@Test
public class IndexTestAddReadme {
    @TestCase
    public func testIndexAdd01(): Unit {
        var flag = 0
        var Indexs11 = IndexOptions()
        Indexs11.fastupdate = false
        let res = Indexs(Indexs11)
        try {
          res.add("1","a aa aaa")
        } catch(e: Exception) {
          flag = 1
        }
        println(res.contain("1"))
        @Assert(flag, 0)
    }
}

```

执行结果如下：
```shell
true
```

##### Index append 追加数据功能示例

```cangjie
from flexSearch4cj import flexSearch4cj.*
from std import unittest.*
from std import unittest.testmacro.*
from std import collection.*
from encoding import json.*

main() {
    var doc = IndexTestappendReadme()
    doc.testIndexappend01()
    return 0
}

@Test
public class IndexTestappendReadme {
    @TestCase
    public func testIndexappend01(): Unit {
        var flag = 0
        var Indexs11 = IndexOptions()
        Indexs11.fastupdate = false
        let res = Indexs(Indexs11)
        try {
          res.append("外卖","外卖小房地产哥7万元小城买房")
        } catch(e: Exception) {
          flag = 1
        }
        println(res.contain("外卖"))
        @Assert(flag, 0)
    }
}

```

执行结果如下：
```shell
true
```

##### Index update 更新数据功能示例

```cangjie
from flexSearch4cj import flexSearch4cj.*
from std import unittest.*
from std import unittest.testmacro.*
from std import collection.*
from encoding import json.*

main() {
    var doc = IndexTestupdateReadme()
    doc.testIndexupdate01()
    return 0
}

@Test
public class IndexTestupdateReadme {
    @TestCase
    public func testIndexupdate01(): Unit {
        var flag = 0
        var Indexs11 = IndexOptions()
        Indexs11.fastupdate = false
        let res = Indexs(Indexs11)
        res.append("1","a aa")
        try {
          res.update("1","udpateIndex")
        } catch(e: Exception) {
          flag = 1
        }
        println(res.contain("1"))
        @Assert(flag, 0)
    }
}
```

执行结果如下：
```shell
true
```

##### Index remove 删除数据功能示例

```cangjie
from flexSearch4cj import flexSearch4cj.*
from std import unittest.*
from std import unittest.testmacro.*
from std import collection.*
from encoding import json.*

main() {
    var doc = IndexTestremoveReadme()
    doc.testIndexremove01()
    return 0
}

@Test
public class IndexTestremoveReadme {
    @TestCase
    public func testIndexremove01(): Unit {
        var flag = 0
        var Indexs11 = IndexOptions()
        Indexs11.fastupdate = false
        let res = Indexs(Indexs11)
        res.add("1","a aa aaa")
        try {
          res.remove("1")
        } catch(e: Exception) {
          flag = 1
        }
        println(res.contain("1"))
        @Assert(flag, 0)
    }
}

```

执行结果如下：
```shell
false
```

##### Index search 搜索数据功能示例

```cangjie
from flexSearch4cj import flexSearch4cj.*
from std import unittest.*
from std import unittest.testmacro.*
from std import collection.*
from encoding import json.*

main() {
    var doc = IndexTestsearchReadme()
    doc.testIndexsearch01()
    return 0
}

@Test
public class IndexTestsearchReadme {
    @TestCase
    public func testIndexsearch01(): Unit {
        var flag = 0
        var Indexs11 = IndexOptions()
        Indexs11.fastupdate = false
        let res = Indexs(Indexs11)
        res.append("外卖","外卖小房地产哥7万元小城买房")
        try {
            res.search(querys:"外卖")
        } catch(e: Exception) {
            flag = 1
        }
        println(res.contain("外卖"))
        @Assert(flag, 0)
    }
}

```

执行结果如下：
```shell
true
```

## 开源协议

Apache License 2.0

## <img alt="" src="./doc/assets/readme-icon-contribute.png" style="display: inline-block;" width=3%/> 参与贡献

欢迎给我们提交 PR，欢迎给我们提交 issue，欢迎参与任何形式的贡献。
