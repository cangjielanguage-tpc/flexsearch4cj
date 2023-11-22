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
    return 0
}

@Test
public class TestSerialize01 {

    @TestCase
    public func testImportDocument01(): Unit {
        let k = "tag"
        let data: HashMap<String, Int64> = HashMap<String, Int64>()
        data.put("Alice", 1)
        data.put("Bob", 2)
        data.put("Charlie", 3)
        let sr = Serialize()
        sr.importDocument(k, data)
    }

    @TestCase
    public func testImportDocument02(): Unit {
        let k = "reg"
        let data: HashMap<String, Int64> = HashMap<String, Int64>()
        data.put("Alice", 1)
        data.put("Bob", 2)
        data.put("Charlie", 3)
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
        let data: HashMap<String, Int64> = HashMap<String, Int64>()
        data.put("Alice", 1)
        data.put("Bob", 2)
        data.put("Charlie", 3)
        let sr = Serialize()
        sr.importDocument(k, data)
    }

    @TestCase
    public func testImportDocument04(): Unit {
        let k = "中国"
        let data: HashMap<String, Int64> = HashMap<String, Int64>()
        data.put("Alice", 1)
        data.put("Bob", 2)
        data.put("Charlie", 3)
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
        let arr = Array<String>(["a", "b", "c", "d"])
        let map = HashMap<String, IndexInterface>()
        map.put("a", IndexImpl())
        map.put("b", IndexImpl())
        DocumentInterface.index = map
        DocumentInterface.field = ArrayList<String>(arr)
        sr.exportDocument(CallbackImpl(), DocumentImpl(), "华为仓颉", 1, 1)
    }

    @TestCase
    public func testExportDocument02(): Unit {
        let sr = Serialize()
        let arr = Array<String>(["a", "b", "c", "d"])
        let map = HashMap<String, IndexInterface>()
        map.put("a", IndexImpl())
        map.put("b", IndexImpl())
        DocumentInterface.index = map
        DocumentInterface.field = ArrayList<String>(arr)
        sr.exportDocument(CallbackImpl(), DocumentImpl(), "中有华为", 0, 0)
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
        sr.exportDocument(CallbackImpl(), IndexImpl(), "中有华为", 5, 1)
    }

    @TestCase
    public func testImportIndex01(): Unit {
        let sr = Serialize()
        try {
            sr.importDocument("", "中有华为")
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
        sr.importIndex("reg", HashMap<String, Int64>())
    }

    @TestCase
    public func testExportIndex01(): Unit {
        let sr = Serialize()
        sr.exportIndex(CallbackImpl(), DocumentImpl(), "中有华为", 5, 0)
    }

    @TestCase
    public func testExportIndex02(): Unit {
        let sr = Serialize()
        sr.exportIndex(CallbackImpl(), DocumentImpl(), "中有华为", 5, 2)
        sr.exportIndex(CallbackImpl(), DocumentImpl(), "中有华为", 5, 3)
        try {
            sr.exportIndex(CallbackImpl(), DocumentImpl(), "中有华为", 5, 1)
        } catch (e: NoneValueException) {
            println("cfg 配置中没有配置完全...")
        }
    }
}

class CallbackImpl <: CallBack {
    public func callBack(key: String, data: Any): ?AsyncFuture {
        return AsyncImpl()
    }
}

class AsyncImpl <: AsyncFuture {
    public func thenRun(r: () -> Unit): Bool {
        return true
    }
}

class DocumentImpl <: DocumentInterface {

    public func export(callback: CallBack, self: Object, field: String, index_doc: Int64, index: Int64): Bool {
        if (index_doc != 0) {
            return true
        }
        return false
    }
}

class IndexImpl <: IndexInterface  {

    public func add(id: Any, content: String): Unit{}
    
    public func append(id: Any, content: String): Unit {}

    public func search(query: Any, limit: Any, options: Any): Array<Any> {
        return Array<Any>()
    }

    public func update(id: Any, content: String): Unit {}

    public func remove(id: Any): Unit {}

    public func export(callback: CallBack, self: Object, fieldKey: String, index_doc: Int64, index: Int64): Bool {
        if (fieldKey != "") {
            return true
        }
        return false
    }

    public func importIndex(key: String, data: Any): Unit {}
}
