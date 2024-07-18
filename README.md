<div align="center">
<h1>flexSearch4cj</h1>
</div>

<p align="center">
<img alt="" src="https://img.shields.io/badge/release-v0.0.1-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/build-pass-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjc-v0.51.4-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjcov-91.5%25-brightgreen" style="display: inline-block;" />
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
├── AppScope
├── doc
├── entry0
│   └── src
│       └── main 
│           ├── cangjie
│           │   └── src
│           └──resources
├── flexsearch
│   └── src
│       └── main
│           ├── cangjie
│           │   └── src
│           └── resource
├── hvigor
├── CHANGELOG.md
├── LICENSE
├── README.md
├── README.OpenSource
```

- `AppScope` 全局资源存放目录和应用全局信息配置目录
- `doc` API文档和使用手册存放目录
- `entry` 工程模块 - 编译生成一个HAP
- `entry src` APP代码目录
- `entry src main` APP项目目录
- `entry src main cangjie` 仓颉UI页面目录
- `entry src main resources` 资源文件目录
- `flexsearch` 工程模块 - 编译生成一个har包
- `flexsearch src` 模块代码目录
- `flexsearch src main` 模块项目目录
- `flexsearch src main cangjie` 仓颉代码目录
- `flexsearch src main resources` 资源文件目录
- `flexsearch src main cangjie src` 仓颉源码目录
- `hvigor` 构建工具目录

### 接口说明

主要是核心类和成员函数说明,详情见 [API](./doc/feature_api.md)

## <img alt="" src="./doc/assets/readme-icon-compile.png" style="display: inline-block;" width=3%/> 使用说明

### 编译构建

DevEco Studio 编译构建

### 功能示例

#### document 文档搜索索引

```cangjie
from flexsearch import flexsearch.*
from std import collection.*
var docdata=HashMap<String, HashMap<String, Any>>()
public func callbackExportDocument(id: String, pojo: HashMap<String, Any>) :Unit{
    docdata.put(id,pojo)
    AppLog.error("export log please check key = ${id}")
}
public class TestFuncDoc {
    public func DocumentInit(): Document {
        var documentOptions = DocumentOptions()
        documentOptions.id="url"
        documentOptions.tag="tag"
        documentOptions.index=Array<String>(["title", "content"])
        documentOptions.store=Array<String>(["url", "title"])
        var options=Preset.DEFAULT.getDocumentOptions()
        options.document=documentOptions
        options.tokenize="strict"
        options.cache=CacheClass(100)
        options.resolution=9
        options.contextDepth = 1
        options.contextBidirectional = false
        options.contextResolution = 1
        options.optimize=true
        options.encode=CharsetOptions.CjkDefault.encode
        options.filter=ArrayList<String>(["的", "又", "及"])
        options.matcher=Option<HashMap<String, String>>.None
        options.stemmer=Option<HashMap<String, String>>.None
        var document = Document(options)
        for (i in 0..docs.size) {
          document.add(docs[i])
        }
        return document
    }
    public func getNoneDocument():Document{
        var options=IndexOptionsForDocumentSearch()
        var document = Document(options)
        return document
    }
    public func oneFieldSearchTest(document: Document): ArrayList<ArrayList<String>>{
        var options: SearchOptions = SearchOptions()
        options.limit = 100
        options.offset = 0
        options.suggest = false
        options.index = ArrayList<String>(["content"])
        options.enrich = true
        return document.search(query: "房地产", options: options)
    }

    public func oneFieldSearchAsyncTest(document: Document): Unit {
        var options: SearchOptions = SearchOptions()
        options.limit = 100
        options.offset = 0
        options.suggest = false
        options.index = ArrayList<String>(["content"])
        options.enrich = true
        let result = document.searchAsync(query: "房地产", options: options)
        AppLog.error("result = ${result.get()}")
    }

    public func multiFieldSearchTest(document: Document): ArrayList<ArrayList<String>>{
        var options: SearchOptions = SearchOptions()
        options.limit = 100
        options.offset = 0
        options.suggest = false
        options.index = ArrayList<String>(["title", "content"])
        options.enrich = false
        options.bool = "or"
        return document.search(query: "房地产", options: options)
    }

    public func paginationQuery(document: Document, offset: Int64): String{
        var options: SearchOptions = SearchOptions()
        options.limit = 1
        options.offset = offset
        options.suggest = false
        let src = document.search(query: "住房", options: options)
        if (src.size == 0) {
          return  "分页内容展示完毕"
        }
        return src.toString()
    }

    public func searchByTag(document: Document): ArrayList<ArrayList<String>>{
        var options: SearchOptions = SearchOptions()
        options.tag = ["房产", "疫情"]
        return document.search(query: "住房", options: options)
    }

    public func storeGetTest(): ArrayList<JsonObject>{
        let stores: ArrayList<JsonObject> = ArrayList<JsonObject>()
        for (i in 1..docs.size) {
        	stores.append(docs[i])
        }
        return stores
    }

    public func storeSetTest(document: Document): JsonObject{
        document.update(JsonObject(HashMap<String,JsonValue>([("url",JsonString("url1")),
                                                   ("tag",JsonString("房产")),
                                                   ("title",JsonString("title")),
                                                   ("content",JsonString(""))
                                                  ])))
        return docs[0]
    }

    public func appendTest(document: Document): ArrayList<ArrayList<String>>{
        document.add(JsonObject(HashMap<String,JsonValue>([("url",JsonString("url15")),
                                                   ("tag",JsonString("拼接")),
                                                   ("title",JsonString("拼接前")),
                                                   ("content",JsonString("这是拼接之前的值"))
                                                  ])), id: "appendTest")
        document.append(JsonObject(HashMap<String,JsonValue>([("url",JsonString("url11")),
                                                   ("tag",JsonString("房产")),
                                                   ("title",JsonString("我是尾接的标题")),
                                                   ("content",JsonString("我是尾接的内容"))
                                                  ])), id: "appendTest")
        var options: SearchOptions = SearchOptions()
        options.index = ArrayList<String>(["title", "content"])
        options.enrich = true
        let result: ArrayList<ArrayList<String>> = document.search(query: "尾接", options: options)
        AppLog.error("append后search(尾接), result = ${result}")
        return result
    }

    public func removeTest(document: Document): Unit {
        var options: SearchOptions = SearchOptions()
        options.limit = 100
        options.offset = 0
        options.suggest = false
        options.index = ArrayList<String>(["title", "content"])
        options.enrich = true
        options.bool = "or"
        let res: ArrayList<ArrayList<String>> = document.search(query: "经济", options: options)
        AppLog.error("removeAsync result please check [before deletion]: ${res}")
        document.remove("url5")
        let res1 = document.search(query: "经济", options: options)
        AppLog.error("removeAsync result please check [after deletion]: ${res1}")
        if (res1.size == 0) {
        	AppLog.error("remove result please check [after deletion]: 已删除....")
        }
    }

    public func updateTest(document: Document): Unit {
        var options: SearchOptions = SearchOptions()
        options.limit = 100
        options.offset = 0
        options.suggest = false
        options.index = ArrayList<String>(["title", "content"])
        options.enrich = false
        options.bool = "or"
        document.add(JsonObject(HashMap<String,JsonValue>([("url",JsonString("url55")),
                                                   ("tag",JsonString("更新")),
                                                   ("title",JsonString("更新前")),
                                                   ("content",JsonString("这是更新之前的值"))
                                                  ])), id: "updateTest")
        document.update(JsonObject(HashMap<String,JsonValue>([("url",JsonString("url2")),
                                                   ("tag",JsonString("疫情")),
                                                   ("title",JsonString("一对母子入境某地确诊,######### update以后的title #########")),
                                                   ("content",JsonString("更新内容陈某，女，31岁，无业，入境前半年一直在某地区居住生活，以居家为主，2-3天外出买菜一次。7月17日凌晨出现咽痛，无发热等其他症状..."))
                                                  ])), id: "updateTest")
        let res = document.search(query: "更新内容", options: options)
        AppLog.error("updateAsync result please check : ${res}")
    }

    public func searchCacheTest(document: Document): ArrayList<ArrayList<String>> {
        return document.search(query: "住房")
    }

    public func exportTest(document: Document): Unit {
        document.exportDocument(callbackExportDocument)
    }

    public func importTest(document: Document): Unit {
        let document2 = DocumentInit()
        for ((k, v) in docdata) {
        	document2.importDocument(k,v)
        }
        var options: SearchOptions = SearchOptions()
        options.limit = 100
        options.offset = 0
        options.suggest = false
        options.index = ArrayList<String>(["title", "content"])
        options.enrich = false
        options.bool = "or"
        let result = document2.search(query: "房地产", options: options)
        AppLog.error("IMPORT log please check : ${result}")
    }
}
```


#### Index 搜索索引

```cangjie
from flexsearch import flexsearch.*
from std import collection.*
var data=HashMap<String, Any>()
public func callbackExportIndex(id: String, pojo: HashMap<String, Any>) :Unit{
    data.put(id,pojo[id])
}
public class TestFuncIndex1 {
    public func IndexInit(): Index {
        var options=IndexOptions()
        options.tokenize = "strict"
        options.resolution = 1
        options.contextDepth = 1
        options.contextBidirectional = false
        options.contextResolution = 1
        options.optimize = false
        options.encode = {str: String => ArrayList<String>(str.toAsciiLower())}
        options.matcher = LangEN().matcher
        options.stemmer = LangEN().stemmer
        options.filter = LangEN().filter
        var index = Index(options)
        for (i in 0..indexData1.size) {
          index.add(i.toString(), indexData1[i]);
        }
        return index
    }
    public func getNoneIndex():Index{
        var options=IndexOptions()
        var index = Index(options)
        return index
    }
    public func addIndex(index: Index): String{
        try {
        	index.add("26","z zz zzz")
            return "add index data of id 26 is success"
        }catch (e: Exception) {
        	return "add index data of id 26 is fail"
        }
    }

    public func removeIndex(index: Index): String{
        try {
            index.remove("0")
            return "remove index data of id 0 is success"
        }catch (e: Exception) {
            return "remove index data of id 0 is fail"
        }
    }

    public func updateIndex(index: Index): String{
        try {
            index.update("1","updateIndex")
            return "update index data of id 0 is success"
        }catch (e: Exception) {
            return "update index data of id 0 is fail"
        }
    }

    public func searchIndex(index: Index): String{
        try {
            var res = index.search(querys:"c")
            return res.toString()
        }catch (e: Exception) {
            return "search index data of id 0 is fail"
        }
    }

    public func appendIndex(index: Index): String{
        try {
            index.append("52","model.appendIndex")
            return "append index data of id 26 is success"
        }catch (e: Exception) {
            return "append index data of id 26 is fail"
        }
    }

    public func exportIndex(index: Index): String{
        try {
            index.exportIndex(callbackExportIndex)
            return "export async method result, exportIndex success"
        }catch (e: Exception) {
            return "export async method result, exportIndex fail"
        }
    }

    public func importIndex(index: Index): String{
        try {
            index.importIndex("reg", data)
            index.importIndex("cfg", data)
            index.importIndex("map", data)
            index.importIndex("ctx", data)
            index.importIndex("oos", data)
            return "import async method result importIndex success"
        }catch (e: Exception) {
            return "import async method result importIndex fail"
        }
    }

}
```

## 约束与限制

在下述版本验证通过：

    DevEco Studio: 5.0.3.400 
    cangjie SDK: 0.5.5
    Cangjie support Plugin: 0.5.5

## 开源协议

本项目基于 [Apache License 2.0](./LICENSE) ，请自由的享受和参与开源。

## <img alt="" src="./doc/assets/readme-icon-contribute.png" style="display: inline-block;" width=3%/> 参与贡献

欢迎给我们提交 PR，欢迎给我们提交 issue，欢迎参与任何形式的贡献。
