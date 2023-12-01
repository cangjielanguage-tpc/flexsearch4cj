// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from flexSearch4cj import flexSearch4cj.*
from std import unittest.*
from std import collection.*
from std import unittest.testmacro.*

main(): Int64 {
    let testLatin01 = TestLatin01()

    testLatin01.testAdvanced()
    testLatin01.testBalance()
    testLatin01.testDefault()
    testLatin01.testExtra()
    testLatin01.testSimple()

    testLatin01.testAdvanced02()
    testLatin01.testBalance02()
    testLatin01.testDefault02()
    testLatin01.testExtra02()
    testLatin01.testSimple02()

    testLatin01.testAdvanced03()
    testLatin01.testBalance03()
    testLatin01.testDefault03()
    testLatin01.testExtra03()
    testLatin01.testSimple03()

    testLatin01.testAdvanced04()
    testLatin01.testBalance04()
    testLatin01.testDefault04()
    testLatin01.testExtra04()
    testLatin01.testSimple04()

    testLatin01.testAdvanced05()
    testLatin01.testBalance05()
    testLatin01.testDefault05()
    testLatin01.testExtra05()
    testLatin01.testSimple05()

    testLatin01.testAdvanced06()
    testLatin01.testBalance06()
    testLatin01.testDefault06()
    testLatin01.testExtra06()
    testLatin01.testSimple06()

    return 0
}

@Test
public class TestLatin01 {

    @TestCase
    public func testAdvanced(): Unit {
        let res = LangAdvanced.encode("adj,@`1n4,132!~~fjlkasnf华为仓颉 1 ", false)
        @Assert(res.toString(), "[atk, 1m4, 132, fklkasmf, 1]")
    }

    @TestCase
    public func testBalance(): Unit {
        let res = LangBalance.encode("adj,@`1n4,132!~~fjlkasnf华为仓颉 1 ")
        @Assert(res.toString(), "[atk, 1m4, 132, fklkasmf, 1, ]")
    }

    @TestCase
    public func testDefault(): Unit {
        let res = LangDefault.encode("adj,@`1n4,132!~~fjlkasnf华为仓颉 1 ")
        @Assert(res.toString(), "[adj,@`1n4,132!~~fjlkasnf华为仓颉 1 ]")
    }

    @TestCase
    public func testExtra(): Unit {
        let res = LangExtra.encode("adj,@`1n4,132!~~fjlkasnf华为仓颉 1 ")
        @Assert(res.toString(), "[[[atk, 1m4, 132, fklksmf, 1, ]]]")
    }

    @TestCase
    public func testSimple(): Unit {
        let res = LangSimple.encode("adj,@`1n4,132!~~fjlkasnf华为仓颉 1 ")
        @Assert(res.toString(), "[adj,@`1n4,132!~~fjlkasnf华为仓颉 1 ]")
    }

    @TestCase
    public func testAdvanced02(): Unit {
        let res = LangAdvanced.encode("~!@#$%^&*()_+{}|:[]';/.,", false)
        @Assert(res.toString(), "[]")
    }

    @TestCase
    public func testBalance02(): Unit {
        let res = LangBalance.encode("~!@#$%^&*()_+{}|:[]';/.,")
        @Assert(res.toString(), "[, ]")
    }

    @TestCase
    public func testDefault02(): Unit {
        let res = LangDefault.encode("~!@#$%^&*()_+{}|:[]';/.,")
        @Assert(res.toString(), "[~!@#$%^&*()_+, |:[]';/.,]")
    }

    @TestCase
    public func testExtra02(): Unit {
        let res = LangExtra.encode("~!@#$%^&*()_+{}|:[]';/.,")
        @Assert(res.toString(), "[[[, ]]]")
    }

    @TestCase
    public func testSimple02(): Unit {
        let res = LangSimple.encode("~!@#$%^&*()_+{}|:[]';/.,")
        @Assert(res.toString(), "[~!@#$%^&*()_+, |:[]';/.,]")
    }

    @TestCase
    public func testAdvanced03(): Unit {
        let res = LangAdvanced.encode("華爲倉頡666 ~", false)
        @Assert(res.toString(), "[6]")
    }

    @TestCase
    public func testBalance03(): Unit {
        let res = LangBalance.encode("華爲倉頡666~")
        @Assert(res.toString(), "[, 6, ]")
    }

    @TestCase
    public func testDefault03(): Unit {
        let res = LangDefault.encode("華爲倉頡666 ~")
        @Assert(res.toString(), "[華爲倉頡666 ~]")
    }

    @TestCase
    public func testExtra03(): Unit {
        let res = LangExtra.encode("華爲倉頡666 ~")
        @Assert(res.toString(), "[[[, 6, ]]]")
    }

    @TestCase
    public func testSimple03(): Unit {
        let res = LangSimple.encode("華爲倉頡666 ~")
        @Assert(res.toString(), "[華爲倉頡666 ~]")
    }

    @TestCase
    public func testAdvanced04(): Unit {
        let res = LangAdvanced.encode("a123", false)
        @Assert(res.toString(), "[a123]")
    }

    @TestCase
    public func testBalance04(): Unit {
        let res = LangBalance.encode("a123")
        @Assert(res.toString(), "[a123]")
    }

    @TestCase
    public func testDefault04(): Unit {
        let res = LangDefault.encode("a123")
        @Assert(res.toString(), "[a123]")
    }

    @TestCase
    public func testExtra04(): Unit {
        let res = LangExtra.encode("a123")
        @Assert(res.toString(), "[[[a123]]]")
    }

    @TestCase
    public func testSimple04(): Unit {
        let res = LangSimple.encode("a123")
        @Assert(res.toString(), "[a123]")
    }

    @TestCase
    public func testAdvanced05(): Unit {
        let res = LangAdvanced.encode("tarzan二等兵精忠报国", false)
        @Assert(res.toString(), "[tarsam]")
    }

    @TestCase
    public func testBalance05(): Unit {
        let res = LangBalance.encode("tarzan二等兵精忠报国")
        @Assert(res.toString(), "[tarsam, ]")
    }

    @TestCase
    public func testDefault05(): Unit {
        let res = LangDefault.encode("tarzan二等兵精忠报国")
        @Assert(res.toString(), "[tarzan二等兵精忠报国]")
    }

    @TestCase
    public func testExtra05(): Unit {
        let res = LangExtra.encode("tarzan二等兵精忠报国")
        @Assert(res.toString(), "[[[trsm, ]]]")
    }

    @TestCase
    public func testSimple05(): Unit {
        let res = LangSimple.encode("tarzan二等兵精忠报国")
        @Assert(res.toString(), "[tarzan二等兵精忠报国]")
    }

    @TestCase
    public func testAdvanced06(): Unit {
        let res = LangAdvanced.encode("scout二等兵盗圣盗走fmvp", false)
        @Assert(res.toString(), "[skot, fmf]")
    }

    @TestCase
    public func testBalance06(): Unit {
        let res = LangBalance.encode("scout二等兵盗圣盗走fmvp")
        @Assert(res.toString(), "[skot, fmf, ]")
    }

    @TestCase
    public func testDefault06(): Unit {
        let res = LangDefault.encode("scout二等兵盗圣盗走fmvp")
        @Assert(res.toString(), "[scout二等兵盗圣盗走fmv, ]")
    }

    @TestCase
    public func testExtra06(): Unit {
        let res = LangExtra.encode("scout二等兵盗圣盗走fmvp")
        @Assert(res.toString(), "[[[skt, fmf, ]]]")
    }

    @TestCase
    public func testSimple06(): Unit {
        let res = LangSimple.encode("scout二等兵盗圣盗走fmvp")
        @Assert(res.toString(), "[scout二等兵盗圣盗走fmv, ]")
    }
}
