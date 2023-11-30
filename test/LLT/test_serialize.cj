// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from flexSearch4cj import flexSearch4cj.*
from std import unittest.*
from std import unittest.testmacro.*
from std import collection.*
from encoding import json.*

main(): Int64 {
    let testSerialize01 = TestSerialize01()
    testSerialize01.testImportDocument01()
    testSerialize01.testImportDocument02()
    testSerialize01.testImportDocument03()
    testSerialize01.testImportDocument04()
    testSerialize01.testExportDocument01()
    testSerialize01.testExportDocument02()
    testSerialize01.testExportDocument03()
    testSerialize01.testExportDocument04()
    testSerialize01.testImportIndex01()
    testSerialize01.testImportIndex02()
    testSerialize01.testImportIndex03()
    testSerialize01.testExportIndex01()
    testSerialize01.testExportIndex02()
    testSerialize01.testExportIndex03()
    testSerialize01.testExportIndex04()
    testSerialize01.testExportIndex05()
    return 0
}

@Test
public class TestSerialize01 {
    var map: HashMap<String, JsonValue> = HashMap<String, JsonValue>()
    var data: JsonObject = JsonObject(map)

    @TestCase
    public func testImportDocument01(): Unit {
        let k = "tag"
        let sr = Serialize()
        sr.importDocument(k, data)
    }

    @TestCase
    public func testImportDocument02(): Unit {
        let k = "reg"
        let sr = Serialize()
        let arr = Array<String>(["a", "b", "c"])
        DocumentInterface.field = ArrayList<String>(arr)
        try {
            sr.importDocument(k, data)
        } catch (e: NoneValueException) {
            println("Document中有些属性没有设置完全....")
        }
    }

    @TestCase
    public func testImportDocument03(): Unit {
        let k = "store"
        let sr = Serialize()
        sr.importDocument(k, data)
    }

    @TestCase
    public func testImportDocument04(): Unit {
        let k = "中国"
        let sr = Serialize()
        try {
            sr.importDocument(k, data)
        } catch (e: IndexOutOfBoundsException) {
            println("key 值设置有误..")
        }
    }

    @TestCase
    public func testExportDocument01(): Unit {
        let sr = Serialize()
        DocumentInterface.field = ArrayList<String>("hello", "cangjie", "good", "lang", "hhh")
        try {
            sr.exportDocument(CallbackImpl(), DocumentImpl(), "hello", 3, 0)
        } catch (e: NoneValueException) {
            println("DocumentImpl 对象有属性没有设置完全...")
        }
    }

    @TestCase
    public func testExportDocument02(): Unit {
        let sr = Serialize()
        DocumentInterface.field = ArrayList<String>("hello", "cangjie", "good", "lang", "hhh")
        var map: HashMap<String, IndexInterface> = HashMap<String, IndexInterface>()
        map.put("lang", IndexImpl())
        DocumentInterface.index = map
        sr.exportDocument(CallbackImpl(), DocumentImpl(), "hello", 3, 0)
    }

    @TestCase
    public func testExportDocument03(): Unit {
        let sr = Serialize()
        let arr = Array<String>(["a", "b", "c", "d"])
        let map = HashMap<String, IndexInterface>()
        map.put("a", IndexImpl())
        map.put("b", IndexImpl())
        DocumentInterface.index = map
        DocumentInterface.field = ArrayList<String>(arr)
        DocumentInterface.tagindex = JsonObject()
        sr.exportDocument(CallbackImpl(), DocumentImpl(), "中有华为", 5, 1)
    }

    @TestCase
    public func testExportDocument04(): Unit {
        let sr = Serialize()
        let arr = Array<String>(["a", "b", "c", "d"])
        let map = HashMap<String, IndexInterface>()
        map.put("a", IndexImpl())
        map.put("b", IndexImpl())
        DocumentInterface.index = map
        DocumentInterface.field = ArrayList<String>(arr)
        DocumentInterface.tagindex = JsonObject()
        sr.exportDocument(CallbackImpl(), DocumentImpl(), "中有华为", 5, 1)
    }

    @TestCase
    public func testImportIndex01(): Unit {
        let sr = Serialize()
        try {
            sr.importDocument("", data)
        } catch (e: IndexOutOfBoundsException) {
            println("key 值设置有误..")
        }
    }

    @TestCase
    public func testImportIndex02(): Unit {
        let sr = Serialize()
        sr.importIndex("cfg", JsonObject())
        sr.importIndex(".map", JsonObject())
        sr.importIndex("ctx", JsonObject())
    }

    @TestCase
    public func testImportIndex03(): Unit {
        let sr = Serialize()
        sr.importIndex("reg", JsonObject())
    }

    @TestCase
    public func testExportIndex01(): Unit {
        let sr = Serialize()
        let b = sr.exportIndex(CallbackImpl(), IndexImpl(), "中有华为", 5, 0)
        @Assert(b, true)
    }

    @TestCase
    public func testExportIndex02(): Unit {
        let sr = Serialize()
        let b = sr.exportIndex(CallbackImpl(), IndexImpl(), "reg", 5, 0)
        @Assert(b, true)
    }

    @TestCase
    public func testExportIndex03(): Unit {
        let sr = Serialize()
        try {
            let b = sr.exportIndex(CallbackImpl(), IndexImpl(), "cfg", 5, 1)
            @Assert(b, true)
        } catch (e: NoneValueException) {
            println("cfg 配置中没有配置完全...")
        }
    }

    @TestCase
    public func testExportIndex04(): Unit {
        let sr = Serialize()
        let b = sr.exportIndex(CallbackImpl(), IndexImpl(), "map", 5, 2)
        @Assert(b, true)
    }

    @TestCase
    public func testExportIndex05(): Unit {
        let sr = Serialize()
        let b = sr.exportIndex(CallbackImpl(), IndexImpl(), "ctx", 5, 3)
        @Assert(b, true)
    }
}

class CallbackImpl <: CallBack {
    public func callBack(key: String, data: JsonValue): ?JsonObject {
        return JsonObject()
    }
}

class DocumentImpl <: DocumentInterface {

    public func importDocument(key: String, data: Any): Unit {}
}

class IndexImpl <: IndexInterface  {

    public func add(id: Int64, content: String): Unit {}

    public func add(id: String, content: String): Unit {}

    public func append(id: Int64, content: String): Unit {}

    public func append(id: String, content: String): Unit {}

    public func search(query: String, limit: Int64, options: JsonObject): ArrayList<String> {
        return ArrayList<String>()
    }

    public func search(query: String, limit: JsonObject, options: JsonObject): ArrayList<String> {
        return ArrayList<String>()
    }

    public func search(query: JsonValue, limit: Int64, options: JsonObject): ArrayList<String> {
        return ArrayList<String>()
    }

    public func search(query: JsonValue, limit: JsonObject, options: JsonObject): ArrayList<String> {
        return ArrayList<String>()
    }

    public func update(id: Int64, content: String): Unit {}

    public func update(id: String, content: String): Unit {}

    public func remove(id: Int64): Unit {}

    public func remove(id: String): Unit {}

    public func importIndex(key: String, data: Any): Unit {}
}
