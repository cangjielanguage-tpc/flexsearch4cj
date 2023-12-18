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
        var cha1 = CacheClasses(100)
        cha1.sets("dsad","564654")
        @Assert(cha1.gets("dsad"), "564654")
    }

    @TestCase
    public func testIndexOptions02(): Unit {
        var Searchs = IndexOptions()
        Searchs.tokenize="cha1666"
        @Assert(Searchs.tokenize, "cha1666")
    }

    @TestCase
    public func testIndexOptions03(): Unit {
        var Searchs = IndexOptions()
        Searchs.rtl=true
        @Assert(Searchs.rtl, true)
    }

    @TestCase
    public func testIndexOptions04(): Unit {
        var Searchs = IndexOptions()
        Searchs.encode=encodes
        var sc = Searchs.encode("dasd").size
        @Assert(sc, 1)
    }

    @TestCase
    public func testIndexOptions05(): Unit {
        var Searchs = IndexOptions()
        Searchs.boost=boosts
        var sc = Searchs.boost.getOrThrow()(ArrayList<String>(),"dasd",100)
        @Assert(sc, Float64(100))
    }

    @TestCase
    public func testIndexOptions06(): Unit {
        var sc1 = Preset.MATCH.getIndexOptions()
        @Assert(sc1.tokenize, "reverse")
    }

    @TestCase
    public func testIndexOptions07(): Unit {
       var sc1 = Preset.SCORE.getIndexOptions()
        @Assert(sc1.minlength, 3)
    }
    @TestCase
    public func testIndexOptions08(): Unit {
        var sc1 = Preset.DEFAULT.getIndexOptions()
        @Assert(sc1.minlength, 1)
    }

    @TestCase
    public func testIndexOptions09(): Unit {
       var sc1 = Preset.MEMORY.getIndexOptions()
        @Assert(sc1.resolution, 3)
    }
    @TestCase
    public func testIndexOptions10(): Unit {
        var sc1 = Preset.PERFORMANCE.getIndexOptions()
        @Assert(sc1.contextDepth, 2)
    }
}
public func encodes(str1: String): ArrayList<String> {
    return ArrayList<String>("asda")
}

public func boosts(str1: ArrayList<String>, str2: String, sc: Int64): Float64 {
    return Float64(sc)
}


public class CacheClasses <: CacheClass {
    public init(limit:Int64) {
        super(limit)
    }
    protected func sets(key: String,value: String) {
        return this.set(key,value)
    }

    protected func gets(key: String): String {
        return this.get(key)
    }
}
