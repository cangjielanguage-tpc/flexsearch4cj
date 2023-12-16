// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from flexSearch4cj import flexSearch4cj.*
from std import unittest.*
from std import unittest.testmacro.*
from std import collection.*
from encoding import json.*

main() {
    var doc = IndexTestappendReadme()
    doc.testIndexappend01()
    return 0
}

@Test
public class IndexTestappendReadme {
    @TestCase
    public func testIndexappend01(): Unit {
        var flag = 0
        var Indexs11 = IndexOptions()
        Indexs11.fastupdate = false
        let res = Indexs(Indexs11)
        try {
          res.append("外卖",JsonString("外卖小房地产哥7万元小城买房"))
        } catch(e: Exception) {
          flag = 1
        }
        println(res.contain("外卖"))
        @Assert(flag, 0)
    }
}
