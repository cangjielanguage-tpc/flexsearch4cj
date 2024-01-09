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
        let res = CharsetOptions.Extra.encode("adj,@`1n4,132!~~fjlkasnf华为仓颉 1 ")
        @Assert(res.toString(), "[atk, 1m4, 132, fklksmf, 1]")
    }
}
