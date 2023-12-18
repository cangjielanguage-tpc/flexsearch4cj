// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from flexSearch4cj import flexSearch4cj.*
from std import unittest.*
from std import unittest.testmacro.*
from std import collection.*
from encoding import json.*

main() {
    var doc = IndexTestremoveReadme()
    doc.testIndexremove01()
    return 0
}

@Test
public class IndexTestremoveReadme {
    @TestCase
    public func testIndexremove01(): Unit {
        var flag = 0
        var Indexs11 = IndexOptions()
        Indexs11.fastupdate = false
        let res = Indexs(Indexs11)
        res.add("1",JsonString("a aa aaa"))
        try {
          res.remove("1")
        } catch(e: Exception) {
          flag = 1
        }
        println(res.contain("1"))
        @Assert(flag, 0)
    }
}
