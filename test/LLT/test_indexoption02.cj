// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from flexSearch4cj import flexSearch4cj.*
from std import unittest.*
from std import collection.*
from encoding import json.*
from std import unittest.testmacro.*

main(): Int64 {
    let testIndexs01 = TestIndexs() 
    testIndexs01.testIndexOptions01()
    testIndexs01.testIndexOptions02()
    testIndexs01.testIndexOptions03()
    testIndexs01.testIndexOptions04()
    testIndexs01.testIndexOptions05()
    testIndexs01.testIndexOptions06()
    testIndexs01.testIndexOptions07()
    testIndexs01.testIndexOptions08()
    return 0
}
@Test
public class TestIndexs {
    @TestCase
    public func testIndexOptions01(): Unit {
        var Searchs = IndexOptionsForDocumentSearch()
        // Searchs.worker=true
        // @Assert(Searchs.worker.getOrThrow(), true)
    }

    @TestCase
    public func testIndexOptions02(): Unit {
        var Searchs = IndexOptionsForDocumentSearch()
        // Searchs.worker=false
        // @Assert(Searchs.worker.getOrThrow(), false)
    }

    @TestCase
    public func testIndexOptions03(): Unit {
        var Searchs = IndexOptionsForDocumentSearch()
        var sc1 = DocumentOptions()
        sc1.id="666"
        Searchs.document=sc1
        var res =Searchs.document.getOrThrow().id
        @Assert(Searchs.document.getOrThrow().id, "666")
    }

    @TestCase
    public func testIndexOptions04(): Unit {
        var src1 = IndexResultUnit(Array<String>(), ArrayList<String>())
        var sqq = Array<IndexResultUnit>(1,item:src1)
        var src2 = IndexResultSet("66", sqq)
        var Searchs = IndexOptionsForDocumentSearch()
        var sc1 = DocumentOptions()
        sc1.id="999dsad"
        Searchs.document=sc1
        var res =Searchs.document.getOrThrow().id
        @Assert(Searchs.document.getOrThrow().id, "999dsad")
    }

    @TestCase
    public func testIndexOptions05(): Unit {
        var Searchs = IndexSearchOptions()
        Searchs.context=false
        @Assert(Searchs.context, false)
    }

    @TestCase
    public func testIndexOptions06(): Unit {
        var Searchs = IndexSearchOptions()
        Searchs.limit=100
        @Assert(Searchs.limit, 100)
    }

    @TestCase
    public func testIndexOptions07(): Unit {
        var Searchs = IndexSearchOptions()
        Searchs.offset=996
        @Assert(Searchs.offset, 996)
    }
    @TestCase
    public func testIndexOptions08(): Unit {
        var Searchs = IndexSearchOptions()
        Searchs.suggest=true
        @Assert(Searchs.suggest, true)
    }

    @TestCase
    public func testIndexOptions09(): Unit {
        var Searchs = IndexSearchOptions()
        Searchs.context=true
        @Assert(Searchs.context, true)
    }
    @TestCase
    public func testIndexOptions10(): Unit {
        var Searchs = IndexSearchOptions()
        Searchs.offset=741
        @Assert(Searchs.offset, 741)
    }
}

