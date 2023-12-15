// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from flexSearch4cj import flexSearch4cj.*
from std import unittest.*
from std import collection.*
from encoding import json.*
from std import unittest.testmacro.*

main(): Int64 {
    let testIndexs01 = TestIndexs()
    testIndexs01.testIndexs()
    return 0
}
@Test
public class TestIndexs {
 @TestCase
    public func testIndexs(): Unit {
        var Indexs11 = IndexOptions()
        Indexs11.fastupdate = false
        let res = Indexs(Indexs11)
        res.append("1",JsonString("a aa"))
        @Assert(res.contain("1"), true)
        @Assert(res.search(querys:"a aa"), ArrayList<String>(["1"]))
        res.update("1",JsonString("udpateIndex"))
        @Assert(res.search(querys:"udpateIndex"), ArrayList<String>(["1"]))
        var sc = res.search(querys:"a aa")
        @Assert(res.search(querys:"a aa"), ArrayList<String>())
    }
}