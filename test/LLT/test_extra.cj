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
        var s1 = CharsetCyrillicDefault()
        var sr1 = Common()
        var sr2 = CharsetLatinDefault()
        var sr3 = CharsetLatinExtra()
        var sr4 = CharsetLatinSimple()
        let res = LangExtras.encodes("adj,@`1n4,132!~~fjlkasnf华为仓颉 1 ")
        // let res = LangExtras.encodes("adj,@`1n4,132!~~fjlkasnf 1 ")
        @Assert(res.toString(), "[atk, 1m4, 132, fklksmf, 1]")
    }
}

public open class LangExtras <: CharsetLatinExtra {

    protected static func encodes(str1: String): ArrayList<String> {
         return LangExtras.encode(str1)
    }
}