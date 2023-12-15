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
        Searchs.pluck=ArrayList<String>("666")
        @Assert(Searchs.pluck.getOrThrow().toString(), "[666]")
    }

    public func testSearchOptions02(): Unit {
        var Searchs = SearchOptions()
        Searchs.pluck=ArrayList<String>("qwewqe)_)+----")
        @Assert(Searchs.pluck.getOrThrow().toString(), "[qwewqe)_)+----]")
    }

    public func testSearchOptions03(): Unit {
        var Searchs = SearchOptions()
        Searchs.index=ArrayList<String>("666")
        @Assert(Searchs.index.getOrThrow().toString(), "[666]")
    }

    public func testSearchOptions04(): Unit {
        var Searchs = SearchOptions()
        Searchs.index=ArrayList<String>("qwewqe)_)+----")
        @Assert(Searchs.index.getOrThrow().toString(), "[qwewqe)_)+----]")
    }

    public func testSearchOptions05(): Unit {
        var Searchs = SearchOptions()
        Searchs.field=ArrayList<String>("666993333")
        @Assert(Searchs.field.getOrThrow().toString(), "[666993333]")
    }

    public func testSearchOptions06(): Unit {
        var Searchs = SearchOptions()
        Searchs.field=ArrayList<String>("你好,qwewqe)_)+----")
        @Assert(Searchs.field.getOrThrow().toString(), "[你好,qwewqe)_)+----]")
    }
}