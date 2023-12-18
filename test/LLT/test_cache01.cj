// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from flexSearch4cj import flexSearch4cj.*
from std import unittest.*
from std import collection.*
from encoding import json.*
from std import unittest.testmacro.*

main(): Int64 {
    let testsCaches01 = TestsCaches()
    testsCaches01.testCache01()
    testsCaches01.testCache02()
    testsCaches01.testCache03()
    testsCaches01.testCache04()
    testsCaches01.testCache05()
    testsCaches01.testCache06()
    testsCaches01.testCache07()
    return 0
}
@Test
public class TestsCaches {
 @TestCase
    public func testCache01(): Unit {
        var src1= CacheClasses(2)
        src1.sets("0","das")
        @Assert(src1.gets("0"), "das")
    }

    public func testCache02(): Unit {
        var src1= CacheClasses(2)
        src1.sets("0","das")
        src1.sets("1","qqq")
        @Assert(src1.gets("0"), "das")
    }

    public func testCache03(): Unit {
        var src1= CacheClasses(2)
        src1.sets("0","das")
        src1.sets("1","qqq")
        src1.sets("2","ppp")
        @Assert(src1.gets("1"), "qqq")
    }

    public func testCache04(): Unit {
        var sc11 = IndexOptions()   
        sc11.cache = CacheClasses(100)
        var res = Indexs(sc11)
        var src1= (res.cache as CacheClasses) ?? CacheClasses(100)
        src1.sets("1","qqq")
        src1.sets("2","ppp")
        let sc = src1.searchCaches("2",100,IndexSearchOptions(),res)
        println(src1.gets("1"))
        @Assert(src1.gets("1"), "qqq")
    }

    public func testCache05(): Unit {
        var sppp = IndexOptions()
        sppp.optimize= false
        sppp.encode= CharsetName.CjkDefaultS.charset()
        sppp.contextResolution= 100
        sppp.resolution= 100
        sppp.tokenize= "full"
        var res = Indexs(sppp)
        res.add("sad999999999999",JsonString("外卖小房地产哥7万元小城买房"))
        var sw = ConfigClass()
        var sw6 = LangAdvanced()
        var sw1 = LangBalance()
        var scc  =LangExtras.encodes("")
        var src1= CacheClasses(100)
        src1.sets("0","das")
        src1.sets("1","das1")
        src1.sets("2","das2")
        src1.dels("1")
        @Assert(src1.gets("0"), "das")
    }

    public func testCache06(): Unit {
        var sppp = IndexOptions()
        sppp.optimize= false
        sppp.tokenize= "reverse"
        var res = Indexs(sppp)
        res.add("sad",JsonString("666"))
        @Assert(res.contain("sad"), true)
    }

    public func testCache07(): Unit {
        var sppp = IndexOptions()
        sppp.optimize= false
        sppp.tokenize= "forward"
        var res = Indexs(sppp)
        res.add("sad",JsonString("666"))
        @Assert(res.contain("sad"), true)
    }
}

public class CacheClasses <: CacheClass {
    public init(limit:Int64) {
        super(limit)
    }
    public func sets(key: String,value: String) {
        return this.set(key,value)
    }

    public func gets(key: String): String {
        return this.get(key)
    }

    public func searchCaches(query1: String, limit: Int64, options: IndexSearchOptions, indexs: Indexs): ArrayList<String> {
        return this.searchCache(query1,limit,options,indexs)
    }

    public func dels(id: String) {
        return this.del(id)
    }
}

public open class LangExtras <: LangExtra {

    protected static func encodes(str1: String): ArrayList<String> {
         return LangExtras.encode(str1)
    }
}