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
        var src1= CacheClass(2)
        src1.set("0","das")
        @Assert(src1.get("0"), "das")
    }

    public func testCache02(): Unit {
        var src1= CacheClass(2)
        src1.set("0","das")
        src1.set("1","qqq")
        @Assert(src1.get("0"), "das")
    }

    public func testCache03(): Unit {
        var src1= CacheClass(2)
        src1.set("0","das")
        src1.set("1","qqq")
        src1.set("2","ppp")
        @Assert(src1.get("1"), "qqq")
    }

    public func testCache04(): Unit {
        var res = Indexs(IndexOptions())
        var src1= res.cache.getOrThrow()
        src1.set("1","qqq")
        src1.set("2","ppp")
        let sc = src1.searchCache("2",100,IndexSearchOptions(),res)
        println(sc)
        @Assert(src1.get("1"), "qqq")
    }

    public func testCache05(): Unit {
        var sppp = IndexOptions()
        sppp.optimize= false
        sppp.encode= CjkDefault.encode
        sppp.contextResolution= 100
        sppp.resolution= 100
        sppp.tokenize= "full"
        var res = Indexs(sppp)
        res.add("sad999999999999",JsonString("外卖小房地产哥7万元小城买房"))
        var sw = ConfigClass()
        var sw6 = LangAdvanced()
        var sw1 = LangBalance()
        var scc  =LangExtra.encode("")
        var src1= CacheClass(100)
        src1.set("0","das")
        src1.set("1","das1")
        src1.set("2","das2")
        src1.del("1")
        @Assert(src1.get("0"), "das")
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