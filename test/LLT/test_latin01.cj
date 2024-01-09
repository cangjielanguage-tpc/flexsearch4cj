// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from flexSearch4cj import flexSearch4cj.*
from std import unittest.*
from std import collection.*
from std import unittest.testmacro.*
from std import regex.*
from std import format.*

main(): Int64 {
    let testLatin01 = TestLatin01()
    testLatin01.execute()
    testLatin01.printResult()
    0
}

@Test
public class TestLatin01 {

    @TestCase
    public func testAdvanced(): Unit {
        let res = CharsetOptions.Advanced.encode("adj,@`1n4,132!~~fjlkasnf华为仓颉 1 ")
        let res6 = CharsetOptions.Advanced.encode("adj,@`1n4,132!~~fjlkasnf华为仓颉 1 ")
        @Assert(res.toString(), "[atk, 1m4, 132, fklkasmf, 1]")
    }

    @TestCase
    public func testBalance(): Unit {
        let res = CharsetOptions.Balance.encode("adj,@`1n4,132!~~fjlkasnf华为仓颉 1 ")
        @Assert(res.toString(), "[atk, 1m4, 132, fklkasmf, 1]")
    }

    @TestCase
    public func testDefault(): Unit {
        let res = CharsetOptions.Default.encode("adj,@`1n4,132!~~fjlkasnf华为仓颉 1 ")
        @Assert(res.toString(), "[adj,@`1n4,132!~~fjlkasnf华为仓颉 1 ]")
    }

    @TestCase
    public func testExtra(): Unit {
        let res = CharsetOptions.Extra.encode("adj,@`1n4,132!~~fjlkasnf华为仓颉 1 ")
        @Assert(res.toString(), "[atk, 1m4, 132, fklksmf, 1]")
    }

    @TestCase
    public func testSimple(): Unit {
        let res = CharsetOptions.Simple.encode("adj,@`1n4,132!~~fjlkasnf华为仓颉 1 ")
        @Assert(res.toString(), "[adj,@`1n4,132!~~fjlkasnf华为仓颉 1 ]")
    }

    @TestCase
    public func testAdvanced02(): Unit {
        let res = CharsetOptions.Advanced.encode("~!@#$%^&*()_+{}|:[]';/.,")
        @Assert(res.toString(), "[]")
    }

    @TestCase
    public func testBalance02(): Unit {
        let res = CharsetOptions.Balance.encode("~!@#$%^&*()_+{}|:[]';/.,")
        @Assert(res.toString(), "[]")
    }

    @TestCase
    public func testDefault02(): Unit {
        let res = CharsetOptions.Default.encode("~!@#$%^&*()_+{}|:[]';/.,")
        @Assert(res.toString(), "[~!@#$%^&*()_+, |:[]';/.,]")
    }

    @TestCase
    public func testExtra02(): Unit {
        let res = CharsetOptions.Extra.encode("~!@#$%^&*()_+{}|:[]';/.,")
        @Assert(res.toString(), "[]")
    }

    @TestCase
    public func testSimple02(): Unit {
        let res = CharsetOptions.Simple.encode("~!@#$%^&*()_+{}|:[]';/.,")
        @Assert(res.toString(), "[~!@#$%^&*()_+, |:[]';/.,]")
    }

    @TestCase
    public func testAdvanced03(): Unit {
        let res = CharsetOptions.Advanced.encode("華爲倉頡666 ~")
        @Assert(res.toString(), "[6]")
    }

    @TestCase
    public func testBalance03(): Unit {
        let res = CharsetOptions.Balance.encode("華爲倉頡666~")
        @Assert(res.toString(), "[6]")
    }

    @TestCase
    public func testDefault03(): Unit {
        let res = CharsetOptions.Default.encode("華爲倉頡666 ~")
        @Assert(res.toString(), "[華爲倉頡666 ~]")
    }

    @TestCase
    public func testExtra03(): Unit {
        let res = CharsetOptions.Extra.encode("華爲倉頡666 ~")
        @Assert(res.toString(), "[6]")
    }

    @TestCase
    public func testSimple03(): Unit {
        let res = CharsetOptions.Simple.encode("華爲倉頡666 ~")
        @Assert(res.toString(), "[華爲倉頡666 ~]")
    }

    @TestCase
    public func testAdvanced04(): Unit {
        let res = CharsetOptions.Advanced.encode("a123")
        @Assert(res.toString(), "[a123]")
    }

    @TestCase
    public func testBalance04(): Unit {
        let res = CharsetOptions.Balance.encode("a123")
        @Assert(res.toString(), "[a123]")
    }

    @TestCase
    public func testDefault04(): Unit {
        let res = CharsetOptions.Default.encode("a123")
        @Assert(res.toString(), "[a123]")
    }

    @TestCase
    public func testExtra04(): Unit {
        let res = CharsetOptions.Extra.encode("a123")
        @Assert(res.toString(), "[a123]")
    }

    @TestCase
    public func testSimple04(): Unit {
        let res = CharsetOptions.Simple.encode("a123")
        @Assert(res.toString(), "[a123]")
    }

    @TestCase
    public func testAdvanced05(): Unit {
        let res = CharsetOptions.Advanced.encode("tarzan二等兵精忠报国")
        @Assert(res.toString(), "[tarsam]")
    }

    @TestCase
    public func testBalance05(): Unit {
        let res = CharsetOptions.Balance.encode("tarzan二等兵精忠报国")
        @Assert(res.toString(), "[tarsam]")
    }

    @TestCase
    public func testDefault05(): Unit {
        let res = CharsetOptions.Default.encode("tarzan二等兵精忠报国")
        @Assert(res.toString(), "[tarzan二等兵精忠报国]")
    }

    @TestCase
    public func testExtra05(): Unit {
        let res = CharsetOptions.Extra.encode("tarzan二等兵精忠报国")
        @Assert(res.toString(), "[trsm]")
    }

    @TestCase
    public func testSimple05(): Unit {
        let res = CharsetOptions.Simple.encode("tarzan二等兵精忠报国")
        @Assert(res.toString(), "[tarzan二等兵精忠报国]")
    }

    @TestCase
    public func testAdvanced06(): Unit {
        let res = CharsetOptions.Advanced.encode("scout二等兵盗圣盗走fmvp")
        @Assert(res.toString(), "[skot, fmf]")
    }

    @TestCase
    public func testBalance06(): Unit {
        let res = CharsetOptions.Balance.encode("scout二等兵盗圣盗走fmvp")
        @Assert(res.toString(), "[skot, fmf]")
    }

    @TestCase
    public func testDefault06(): Unit {
        let res = CharsetOptions.Default.encode("scout二等兵盗圣盗走fmvp")
        @Assert(res.toString(), "[scout二等兵盗圣盗走fmv, ]")
    }

    @TestCase
    public func testExtra06(): Unit {
        let res = CharsetOptions.Extra.encode("scout二等兵盗圣盗走fmvp")
        @Assert(res.toString(), "[skt, fmf]")
    }

    @TestCase
    public func testSimple06(): Unit {
        let res = CharsetOptions.Simple.encode("scout二等兵盗圣盗走fmvp")
        let str = "scout二等兵盗圣盗走fmvp"
        let reg = Regex("[\u{0300}-\u{036f}]")
        println("二等兵盗圣盗走".toArray() |> map<Byte,String>{b=>b.format("x")} |> collectArray)
        println("二等兵盗圣盗走".toRuneArray() |> map<Rune,String>{b=>b.hashCode().format("x")} |> collectArray)
        println("二等兵盗圣盗走".toRuneArray() |> map<Rune,String>{b=>UInt32(b).format("x")} |> collectArray)
        println('\u{4e8c}')
        println('二')
        @Assert(res.toString(), "[scout二等兵盗圣盗走fmv, ]")
    }
}

