// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from flexSearch4cj import flexSearch4cj.*
from std import unittest.*
from std import unittest.testmacro.*

main(): Int64 {
    let testTestCharsetName = TestCharsetName()
    testTestCharsetName.testTestCharsetName01()
    testTestCharsetName.testTestCharsetName02()
    testTestCharsetName.testTestCharsetName03()
    testTestCharsetName.testTestCharsetName04()
    testTestCharsetName.testTestCharsetName05()
    testTestCharsetName.testTestCharsetName06()
    testTestCharsetName.testTestCharsetName07()
    testTestCharsetName.testTestCharsetName08()
    testTestCharsetName.testTestCharsetName09()
    testTestCharsetName.testTestCharsetName10()
    return 0
}

@Test
public class TestCharsetName {

    @TestCase
    public func testTestCharsetName01(): Unit {
        var sc = Global()
        var src = CharsetName.Default
        @Assert(src.totokenize(), "")
        @Assert(src.tortl(), false)
    }

    @TestCase
    public func testTestCharsetName02(): Unit {
        var src = CharsetName.Simple
        @Assert(src.totokenize(), "")
        @Assert(src.tortl(), false)
    }

    @TestCase
    public func testTestCharsetName03(): Unit {
        var src = CharsetName.Balance
        @Assert(src.totokenize(), "")
        @Assert(src.tortl(), false)
    }

    @TestCase
    public func testTestCharsetName04(): Unit {
        var src = CharsetName.Advanced
        @Assert(src.totokenize(), "")
        @Assert(src.tortl(), false)
    }

    @TestCase
    public func testTestCharsetName05(): Unit {
        var src = CharsetName.Extra
        @Assert(src.totokenize(), "")
        @Assert(src.tortl(), false)
    }

    @TestCase
    public func testTestCharsetName06(): Unit {
        var src = CharsetName.CjkDefaultS
        @Assert(src.totokenize(), "strict")
        @Assert(src.tortl(), false)
    }

    @TestCase
    public func testTestCharsetName07(): Unit {
        var src = CharsetName.CyrDefaultS
        @Assert(src.totokenize(), "")
        @Assert(src.tortl(), true)
    }

    @TestCase
    public func testTestCharsetName08(): Unit {
        var src = CharsetName.AraDefaultS
        @Assert(src.totokenize(), "")
        @Assert(src.tortl(), false)
    }

    @TestCase
    public func testTestCharsetName09(): Unit {
        var src = CharsetName.CyrDefaultS
        @Assert(src.totokenize(), "")
        @Assert(src.tortl(), true)
    }

    @TestCase
    public func testTestCharsetName10(): Unit {
        var src = CharsetName.Default
        @Assert(src.toString(), "Default")
        var src1 = CharsetName.Simple
        @Assert(src1.toString(), "Simple")
        var src2 = CharsetName.Balance
        @Assert(src2.toString(), "Balance")
        var src3 = CharsetName.Advanced
        @Assert(src3.toString(), "Advanced")
        var src4 = CharsetName.Extra
        @Assert(src4.toString(), "Extra")
        var src5 = CharsetName.CjkDefaultS
        @Assert(src5.toString(), "CjkDefaultS")
        var src6 = CharsetName.CyrDefaultS
        @Assert(src6.toString(), "CyrDefaultS")
        var src7 = CharsetName.AraDefaultS
        @Assert(src7.toString(), "AraDefaultS")
    }

}
