// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from flexSearch4cj import flexSearch4cj.*
from std import unittest.*
from std import collection.*
from encoding import json.*
from std import unittest.testmacro.*

main(): Int64 {
    let testIndexs01 = TestIndexs()
    testIndexs01.testSearchOptions01()
    testIndexs01.testSearchOptions02()
    testIndexs01.testSearchOptions03()
    testIndexs01.testSearchOptions04()
    testIndexs01.testSearchOptions05()
    testIndexs01.testSearchOptions06()
    return 0
}
@Test
public class TestIndexs {
 @TestCase
    public func testSearchOptions01(): Unit {
        var Searchs = SearchOptions()
        Searchs.tag=Array<String>(10,item: "666")
        @Assert(Searchs.tag.getOrThrow().toString(), "[666, 666, 666, 666, 666, 666, 666, 666, 666, 666]")
    }

    public func testSearchOptions02(): Unit {
        var Searchs = SearchOptions()
        Searchs.tag=Array<String>(5,item: "wqewqe")
        @Assert(Searchs.tag.getOrThrow().toString(), "[wqewqe, wqewqe, wqewqe, wqewqe, wqewqe]")
    }

    public func testSearchOptions03(): Unit {
        var Searchs = SearchOptions()
        Searchs.enrich=true
        @Assert(Searchs.enrich, true)
    }

    public func testSearchOptions04(): Unit {
        var Searchs = SearchOptions()
        Searchs.enrich=false
        @Assert(Searchs.enrich, false)
    }

    public func testSearchOptions05(): Unit {
        var Searchs = SearchOptions()
        Searchs.bool="nihao,中国"
        @Assert(Searchs.bool, "nihao,中国")
    }

    public func testSearchOptions06(): Unit {
        var Searchs = SearchOptions()
        Searchs.bool="1949"
        @Assert(Searchs.bool, "1949")
    }
}