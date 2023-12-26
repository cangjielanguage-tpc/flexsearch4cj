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

    // testLatin01.testAdvanced()
    // testLatin01.testBalance()
    // testLatin01.testDefault()
    // testLatin01.testExtra()
    // testLatin01.testSimple()

    // testLatin01.testAdvanced02()
    // testLatin01.testBalance02()
    // testLatin01.testDefault02()
    // testLatin01.testExtra02()
    // testLatin01.testSimple02()

    // testLatin01.testAdvanced03()
    // testLatin01.testBalance03()
    // testLatin01.testDefault03()
    // testLatin01.testExtra03()
    // testLatin01.testSimple03()

    // testLatin01.testAdvanced04()
    // testLatin01.testBalance04()
    // testLatin01.testDefault04()
    // testLatin01.testExtra04()
    // testLatin01.testSimple04()

    // testLatin01.testAdvanced05()
    // testLatin01.testBalance05()
    // testLatin01.testDefault05()
    // testLatin01.testExtra05()
    // testLatin01.testSimple05()

    // testLatin01.testAdvanced06()
    // testLatin01.testBalance06()
    // testLatin01.testDefault06()
    // testLatin01.testExtra06()
    // testLatin01.testSimple06()

    testLatin01.execute()
    testLatin01.printResult()

    // testLatin01.getTestInfo().errorCount + testLatin01.getTestInfo().failedCount
    0
}

@Test
public class TestLatin01 {

    @TestCase
    public func testAdvanced(): Unit {
        let res = LangAdvanceds.encodes("adj,@`1n4,132!~~fjlkasnf华为仓颉 1 ", false)
        let res6 = LangAdvanceds.encodes("adj,@`1n4,132!~~fjlkasnf华为仓颉 1 ")
        @Assert(res.toString(), "[atk, 1m4, 132, fklkasmf, 1]")
    }

    @TestCase
    public func testBalance(): Unit {
        let res = LangBalances.encodes("adj,@`1n4,132!~~fjlkasnf华为仓颉 1 ")
        @Assert(res.toString(), "[atk, 1m4, 132, fklkasmf, 1]")
    }

    @TestCase
    public func testDefault(): Unit {
        let res = LangDefaults.encodes("adj,@`1n4,132!~~fjlkasnf华为仓颉 1 ")
        @Assert(res.toString(), "[adj,@`1n4,132!~~fjlkasnf华为仓颉 1 ]")
    }

    @TestCase
    public func testExtra(): Unit {
        let res = LangExtras.encodes("adj,@`1n4,132!~~fjlkasnf华为仓颉 1 ")
        @Assert(res.toString(), "[atk, 1m4, 132, fklksmf, 1]")
    }

    @TestCase
    public func testSimple(): Unit {
        let res = LangSimples.encodes("adj,@`1n4,132!~~fjlkasnf华为仓颉 1 ")
        @Assert(res.toString(), "[adj,@`1n4,132!~~fjlkasnf华为仓颉 1 ]")
    }

    @TestCase
    public func testAdvanced02(): Unit {
        let res = LangAdvanceds.encodes("~!@#$%^&*()_+{}|:[]';/.,", false)
        @Assert(res.toString(), "[]")
    }

    @TestCase
    public func testBalance02(): Unit {
        let res = LangBalances.encodes("~!@#$%^&*()_+{}|:[]';/.,")
        @Assert(res.toString(), "[]")
    }

    @TestCase
    public func testDefault02(): Unit {
        let res = LangDefaults.encodes("~!@#$%^&*()_+{}|:[]';/.,")
        @Assert(res.toString(), "[~!@#$%^&*()_+, |:[]';/.,]")
    }

    @TestCase
    public func testExtra02(): Unit {
        let res = LangExtras.encodes("~!@#$%^&*()_+{}|:[]';/.,")
        @Assert(res.toString(), "[]")
    }

    @TestCase
    public func testSimple02(): Unit {
        let res = LangSimples.encodes("~!@#$%^&*()_+{}|:[]';/.,")
        @Assert(res.toString(), "[~!@#$%^&*()_+, |:[]';/.,]")
    }

    @TestCase
    public func testAdvanced03(): Unit {
        let res = LangAdvanceds.encodes("華爲倉頡666 ~", false)
        @Assert(res.toString(), "[6]")
    }

    @TestCase
    public func testBalance03(): Unit {
        let res = LangBalances.encodes("華爲倉頡666~")
        @Assert(res.toString(), "[6]")
    }

    @TestCase
    public func testDefault03(): Unit {
        let res = LangDefaults.encodes("華爲倉頡666 ~")
        @Assert(res.toString(), "[華爲倉頡666 ~]")
    }

    @TestCase
    public func testExtra03(): Unit {
        let res = LangExtras.encodes("華爲倉頡666 ~")
        @Assert(res.toString(), "[6]")
    }

    @TestCase
    public func testSimple03(): Unit {
        let res = LangSimples.encodes("華爲倉頡666 ~")
        @Assert(res.toString(), "[華爲倉頡666 ~]")
    }

    @TestCase
    public func testAdvanced04(): Unit {
        let res = LangAdvanceds.encodes("a123", false)
        @Assert(res.toString(), "[a123]")
    }

    @TestCase
    public func testBalance04(): Unit {
        let res = LangBalances.encodes("a123")
        @Assert(res.toString(), "[a123]")
    }

    @TestCase
    public func testDefault04(): Unit {
        let res = LangDefaults.encodes("a123")
        @Assert(res.toString(), "[a123]")
    }

    @TestCase
    public func testExtra04(): Unit {
        let res = LangExtras.encodes("a123")
        @Assert(res.toString(), "[a123]")
    }

    @TestCase
    public func testSimple04(): Unit {
        let res = LangSimples.encodes("a123")
        @Assert(res.toString(), "[a123]")
    }

    @TestCase
    public func testAdvanced05(): Unit {
        let res = LangAdvanceds.encodes("tarzan二等兵精忠报国", false)
        @Assert(res.toString(), "[tarsam]")
    }

    @TestCase
    public func testBalance05(): Unit {
        let res = LangBalances.encodes("tarzan二等兵精忠报国")
        @Assert(res.toString(), "[tarsam]")
    }

    @TestCase
    public func testDefault05(): Unit {
        let res = LangDefaults.encodes("tarzan二等兵精忠报国")
        @Assert(res.toString(), "[tarzan二等兵精忠报国]")
    }

    @TestCase
    public func testExtra05(): Unit {
        let res = LangExtras.encodes("tarzan二等兵精忠报国")
        @Assert(res.toString(), "[trsm]")
    }

    @TestCase
    public func testSimple05(): Unit {
        let res = LangSimples.encodes("tarzan二等兵精忠报国")
        @Assert(res.toString(), "[tarzan二等兵精忠报国]")
    }

    @TestCase
    public func testAdvanced06(): Unit {
        let res = LangAdvanceds.encodes("scout二等兵盗圣盗走fmvp", false)
        @Assert(res.toString(), "[skot, fmf]")
    }

    @TestCase
    public func testBalance06(): Unit {
        let res = LangBalances.encodes("scout二等兵盗圣盗走fmvp")
        @Assert(res.toString(), "[skot, fmf]")
    }

    @TestCase
    public func testDefault06(): Unit {
        let res = LangDefaults.encodes("scout二等兵盗圣盗走fmvp")
        @Assert(res.toString(), "[scout二等兵盗圣盗走fmv, ]")
    }

    @TestCase
    public func testExtra06(): Unit {
        let res = LangExtras.encodes("scout二等兵盗圣盗走fmvp")
        @Assert(res.toString(), "[skt, fmf]")
    }

    @TestCase
    public func testSimple06(): Unit {
        let res = LangSimples.encodes("scout二等兵盗圣盗走fmvp")
        let str = "scout二等兵盗圣盗走fmvp"
        // println(normalize("scout二等兵盗圣盗走fmvp"))
        let reg = Regex("[\u{0300}-\u{036f}]")
        // println(regex_normalize.matcher(str).replaceAll(""))
        println("二等兵盗圣盗走".toArray() |> map<Byte,String>{b=>b.format("x")} |> collectArray)
        println("二等兵盗圣盗走".toRuneArray() |> map<Rune,String>{b=>b.hashCode().format("x")} |> collectArray)
        println("二等兵盗圣盗走".toRuneArray() |> map<Rune,String>{b=>UInt32(b).format("x")} |> collectArray)
        println('\u{4e8c}')
        println('二')
        @Assert(res.toString(), "[scout二等兵盗圣盗走fmv, ]")
    }
}

public open class LangAdvanceds <: CharsetLatinAdvanced {

    public static func encodes(str1: String, _skip_postprocessing: Bool): ArrayList<String> {
        // return LangAdvanceds.encode(str1,_skip_postprocessing)
        return LangAdvanceds.encode(str1)
    }

    protected static func encodes(str1: String): ArrayList<String> {
         return LangAdvanceds.encode(str1)
    }
}

public open class LangBalances <: CharsetLatinBalance {

    protected static func encodes(str1: String): ArrayList<String> {
         return LangBalances.encode(str1)
    }
}

public open class LangDefaults <: CharsetLatinDefault {

    protected static func encodes(str1: String): ArrayList<String> {
         return LangDefaults.encode(str1)
    }
}

public open class LangExtras <: CharsetLatinExtra {

    protected static func encodes(str1: String): ArrayList<String> {
         return LangExtras.encode(str1)
    }
}

public open class LangSimples <: CharsetLatinSimple {

    protected static func encodes(str1: String): ArrayList<String> {
         return LangSimples.encode(str1)
    }
}

