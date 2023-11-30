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
        var la = LangAdvanced()
        let res = la.encode("adj,@`1n4,132!~~fjlkasnf华为仓颉 1 ", false)
        @Assert(res.toString(), "[atk, 1m4, 132, fklkasmf, 1]")
    }

    @TestCase
    public func testBalance(): Unit {
        var lb = LangBalance()
        let res = lb.encode("adj,@`1n4,132!~~fjlkasnf华为仓颉 1 ")
        @Assert(res.toString(), "[atk, 1m4, 132, fklkasmf, 1, ]")
    }

    @TestCase
    public func testDefault(): Unit {
        var ld = LangDefault()
        let res = ld.encode("adj,@`1n4,132!~~fjlkasnf华为仓颉 1 ")
        @Assert(res.toString(), "[adj,@`1n4,132!~~fjlkasnf华为仓颉 1 ]")
    }

    @TestCase
    public func testExtra(): Unit {
        var le = LangExtra()
        let res = le.encode("adj,@`1n4,132!~~fjlkasnf华为仓颉 1 ")
        @Assert(res.toString(), "[atk, 1m4, 132, fklksmf, 1]")
    }

    @TestCase
    public func testSimple(): Unit {
        var ls = LangSimple()
        let res = ls.encode("adj,@`1n4,132!~~fjlkasnf华为仓颉 1 ")
        @Assert(res.toString(), "[adj,@`1n4,132!~~fjlkasnf华为仓颉 1 ]")
    }

    @TestCase
    public func testAdvanced02(): Unit {
        var la = LangAdvanced()
        let res = la.encode("~!@#$%^&*()_+{}|:[]';/.,", false)
        @Assert(res.toString(), "[]")
    }

    @TestCase
    public func testBalance02(): Unit {
        var lb = LangBalance()
        let res = lb.encode("~!@#$%^&*()_+{}|:[]';/.,")
        @Assert(res.toString(), "[, ]")
    }

    @TestCase
    public func testDefault02(): Unit {
        var ld = LangDefault()
        let res = ld.encode("~!@#$%^&*()_+{}|:[]';/.,")
        @Assert(res.toString(), "[~!@#$%^&*()_+, |:[]';/.,]")
    }

    @TestCase
    public func testExtra02(): Unit {
        var le = LangExtra()
        let res = le.encode("~!@#$%^&*()_+{}|:[]';/.,")
        @Assert(res.toString(), "[]")
    }

    @TestCase
    public func testSimple02(): Unit {
        var ls = LangSimple()
        let res = ls.encode("~!@#$%^&*()_+{}|:[]';/.,")
        @Assert(res.toString(), "[~!@#$%^&*()_+, |:[]';/.,]")
    }

    @TestCase
    public func testAdvanced03(): Unit {
        var la = LangAdvanced()
        let res = la.encode("華爲倉頡666 ~", false)
        @Assert(res, "[6]")
    }

    @TestCase
    public func testBalance03(): Unit {
        var lb = LangBalance()
        let res = lb.encode("華爲倉頡666~")
        @Assert(res.toString(), "[, 6, ]")
    }

    @TestCase
    public func testDefault03(): Unit {
        var ld = LangDefault()
        let res = ld.encode("華爲倉頡666 ~")
        @Assert(res.toString(), "[華爲倉頡666 ~]")
    }

    @TestCase
    public func testExtra03(): Unit {
        var le = LangExtra()
        let res = le.encode("華爲倉頡666 ~")
        @Assert(res.toString(), "[6]")
    }

    @TestCase
    public func testSimple03(): Unit {
        var ls = LangSimple()
        let res = ls.encode("華爲倉頡666 ~")
        @Assert(res.toString(), "[華爲倉頡666 ~]")
    }

    @TestCase
    public func testAdvanced04(): Unit {
        var la = LangAdvanced()
        let res = la.encode("a123", false)
        @Assert(res, "[a123]")
    }

    @TestCase
    public func testBalance04(): Unit {
        var lb = LangBalance()
        let res = lb.encode("a123")
        @Assert(res.toString(), "[a123]")
    }

    @TestCase
    public func testDefault04(): Unit {
        var ld = LangDefault()
        let res = ld.encode("a123")
        @Assert(res.toString(), "[a123]")
    }

    @TestCase
    public func testExtra04(): Unit {
        var le = LangExtra()
        let res = le.encode("a123")
        @Assert(res.toString(), "[a123]")
    }

    @TestCase
    public func testSimple04(): Unit {
        var ls = LangSimple()
        let res = ls.encode("a123")
        @Assert(res.toString(), "[a123]")
    }

    @TestCase
    public func testAdvanced05(): Unit {
        var la = LangAdvanced()
        let res = la.encode("tarzan二等兵精忠报国", false)
        @Assert(res, "[tarsam]")
    }

    @TestCase
    public func testBalance05(): Unit {
        var lb = LangBalance()
        let res = lb.encode("tarzan二等兵精忠报国")
        @Assert(res.toString(), "[tarsam, ]")
    }

    @TestCase
    public func testDefault05(): Unit {
        var ld = LangDefault()
        let res = ld.encode("tarzan二等兵精忠报国")
        @Assert(res.toString(), "[tarzan二等兵精忠报国]")
    }

    @TestCase
    public func testExtra05(): Unit {
        var le = LangExtra()
        let res = le.encode("tarzan二等兵精忠报国")
        @Assert(res.toString(), "[trsm]")
    }

    @TestCase
    public func testSimple05(): Unit {
        var ls = LangSimple()
        let res = ls.encode("tarzan二等兵精忠报国")
        @Assert(res.toString(), "[tarzan二等兵精忠报国]")
    }

    @TestCase
    public func testAdvanced06(): Unit {
        var la = LangAdvanced()
        let res = la.encode("scout二等兵盗圣盗走fmvp", false)
        @Assert(res, "[skot, fmf]")
    }

    @TestCase
    public func testBalance06(): Unit {
        var lb = LangBalance()
        let res = lb.encode("scout二等兵盗圣盗走fmvp")
        @Assert(res.toString(), "[skot, fmf, ]")
    }

    @TestCase
    public func testDefault06(): Unit {
        var ld = LangDefault()
        let res = ld.encode("scout二等兵盗圣盗走fmvp")
        @Assert(res.toString(), "[scout二等兵盗圣盗走fmv, ]")
    }

    @TestCase
    public func testExtra06(): Unit {
        var le = LangExtra()
        let res = le.encode("scout二等兵盗圣盗走fmvp")
        @Assert(res.toString(), "[skt, fmf]")
    }

    @TestCase
    public func testSimple06(): Unit {
        var ls = LangSimple()
        let res = ls.encode("scout二等兵盗圣盗走fmvp")
        @Assert(res.toString(), "[scout二等兵盗圣盗走fmv, ]")
    }
}
