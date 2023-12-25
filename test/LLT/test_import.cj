// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from flexSearch4cj import flexSearch4cj.*
from std import unittest.*
from std import unittest.testmacro.*
from std import collection.*
from encoding import json.*

main() {
    var doc = TestImportDocument()
    doc.test01()
    doc.test02()
    doc.test03()
    doc.test04()
    doc.test05()
}

@Test
public class TestImportDocument {

    @TestCase
    public func test01(): Unit {
        var search = IndexOptionsForDocumentSearch()
        var d: Document = Document(search)
        var sc = FlexSearchPojo()
        var data = HashMap<String, ArrayList<String>>()
        data.put("iosop",ArrayList<String>())
        sc.tagindex = data
        d.importDocument("tag",sc)
        var searchOption=SearchOptions()
        var scq = d.search(query:"房地产",options:searchOption)
        @Assert(scq.toString(), "[]")
    }

    @TestCase
    public func test02(): Unit {
        var documentOption = DocumentOptions()
        var sqp = Array<String>(10, item: "sc")
        documentOption.field = sqp
        var search = IndexOptionsForDocumentSearch()
        search.document = documentOption
        var d: Document = Document(search)
        var sc = FlexSearchPojo()
        d.importDocument("reg",sc)
        var searchOption=SearchOptions()
        var scq = d.search(query:"房地产",options:searchOption)
        @Assert(scq.toString(), "[]")
    }

    @TestCase
    public func test03(): Unit {
        var documentOption = DocumentOptions()
        var sqp = Array<String>(10, item: "sc")
        documentOption.field = sqp
        var search = IndexOptionsForDocumentSearch()
        search.document = documentOption
        var d: Document = Document(search)
        var sc = FlexSearchPojo()
        d.importDocument("store",sc)
        var searchOption=SearchOptions()
        var scq = d.search(query:"房地产",options:searchOption)
        @Assert(scq.toString(), "[]")
    }

    @TestCase
    public func test04(): Unit {
        var documentOption = DocumentOptions()
        var sqp = Array<String>(10, item: "sc")
        documentOption.field = sqp
        var search = IndexOptionsForDocumentSearch()
        search.document = documentOption
        var d: Document = Document(search)
        var sc = FlexSearchPojo()
        var flag = 0
        try {
          d.importDocument("imports.oos",sc)
        } catch(e: Exception) {
          flag = 1
        }
        @Assert(flag, 1)
    }

    @TestCase
    public func test05(): Unit {
        var documentOption = DocumentOptions()
        var sqp = Array<String>(10, item: "sc")
        documentOption.field = sqp
        var search = IndexOptionsForDocumentSearch()
        search.document = documentOption
        var d: Document = Document(search)
        d.exportDocument("ss",CallbackExportDocument,index_doc:10,index:5)
        var searchOption=SearchOptions()
        var scq = d.search(query:"房地产",options:searchOption)
        @Assert(scq.toString(), "[]")
    }
}

public func CallbackExportDocument(id: String, pojo: FlexSearchPojo) {

}