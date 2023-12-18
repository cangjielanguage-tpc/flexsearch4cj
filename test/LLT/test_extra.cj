// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from flexSearch4cj import flexSearch4cj.*
from std import unittest.*
from std import collection.*
from std import unittest.testmacro.*

main(): Int64 {
    let testLatin01 = TestLatin01()
    testLatin01.testExtra()
    return 0
}
@Test
public class TestLatin01 {
 @TestCase
    public func testExtra(): Unit {
        var s1 = LangCyrillic()
        var sr1 = Common()
        var sr2 = LangDefault()
        var sr3 = LangExtra()
        var sr4 = LangSimple()
        let res = LangExtras.encodes("adj,@`1n4,132!~~fjlkasnf华为仓颉 1 ")
        @Assert(res.toString(), "[atk, 1m4, 132, fklksmf, 1]")
    }
}

public open class LangExtras <: LangExtra {

    protected static func encodes(str1: String): ArrayList<String> {
         return LangExtras.encode(str1)
    }
}