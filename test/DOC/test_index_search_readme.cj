// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from flexSearch4cj import flexSearch4cj.*
from std import unittest.*
from std import unittest.testmacro.*
from std import collection.*
from encoding import json.*

main() {
    var doc = IndexTestsearchReadme()
    doc.testIndexsearch01()
    return 0
}

@Test
public class IndexTestsearchReadme {
    @TestCase
    public func testIndexsearch01(): Unit {
        var flag = 0
        var Indexs11 = IndexOptions()
        Indexs11.fastupdate = false
        let res = Indexs(Indexs11)
        res.append("外卖",JsonString("外卖小房地产哥7万元小城买房"))
        try {
            res.search(querys:"外卖")
        } catch(e: Exception) {
            flag = 1
        }
        println(res.contain("外卖"))
        @Assert(flag, 0)
    }
}
