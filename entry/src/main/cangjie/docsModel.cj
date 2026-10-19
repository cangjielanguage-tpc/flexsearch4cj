/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package ohos_app_cangjie_entry
import std.collection.*
import flexsearch.*
import stdx.encoding.json.*
internal import ohos.base.AppLog
var docdata=HashMap<String, HashMap<String, Any>>()
public func callbackExportDocument(id: String, pojo: HashMap<String, Any>) :Unit{
    docdata.add(id,pojo)
    AppLog.error("export log please check key = ${id}")
}
public class TestFuncDoc {
    public func DocumentInit(): Document {
        var documentOptions = DocumentOptions()
        documentOptions.id="url"
        documentOptions.tag="tag"
        documentOptions.index=["title", "content"]
        documentOptions.store=["url", "title"]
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
        return document.search(options: options)
    }

    public func storeGetTest(): ArrayList<JsonObject>{
        let stores: ArrayList<JsonObject> = ArrayList<JsonObject>()
        for (i in 1..docs.size) {
        	stores.add(docs[i])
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

















