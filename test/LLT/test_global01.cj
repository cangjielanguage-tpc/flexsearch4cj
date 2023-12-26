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
    return 0
}

@Test
public class TestCharsetName {

    @TestCase
    public func testTestCharsetName01(): Unit {
        // var sc = Global()
        var src = CharsetOptions.Default
        @Assert(src.tokenize, "")
        @Assert(src.rtl, false)
    }

    @TestCase
    public func testTestCharsetName02(): Unit {
        var src = CharsetOptions.Simple
        @Assert(src.tokenize, "")
        @Assert(src.rtl, false)
    }

    @TestCase
    public func testTestCharsetName03(): Unit {
        var src = CharsetOptions.Balance
        @Assert(src.tokenize, "")
        @Assert(src.rtl, false)
    }

    @TestCase
    public func testTestCharsetName04(): Unit {
        var src = CharsetOptions.Advanced
        @Assert(src.tokenize, "")
        @Assert(src.rtl, false)
    }

    @TestCase
    public func testTestCharsetName05(): Unit {
        var src = CharsetOptions.Extra
        @Assert(src.tokenize, "")
        @Assert(src.rtl, false)
    }

    @TestCase
    public func testTestCharsetName06(): Unit {
        var src = CharsetOptions.CjkDefault
        @Assert(src.tokenize, "strict")
        @Assert(src.rtl, false)
    }

    @TestCase
    public func testTestCharsetName07(): Unit {
        var src = CharsetOptions.CyrDefault
        @Assert(src.tokenize, "")
        @Assert(src.rtl, false)
    }

    @TestCase
    public func testTestCharsetOptions08(): Unit {
        var src = CharsetOptions.AraDefault
        @Assert(src.tokenize, "")
        @Assert(src.rtl, true)
    }

    @TestCase
    public func testTestCharsetName08(): Unit {
        var src = CharsetOptions.AraDefault
        @Assert(src.tokenize, "")
        @Assert(src.rtl, true)
    }

    @TestCase
    public func testTestCharsetName09(): Unit {
        var src = CharsetOptions.CyrDefault
        @Assert(src.tokenize, "")
        @Assert(src.rtl, false)
    }

    @TestCase
    public func testTestCharsetOptions10(): Unit {
        var src = CharsetOptions.Default
        // @Assert(src.toString(), "Default")
        var src1 = CharsetOptions.Simple
        // @Assert(src1.toString(), "Simple")
        var src2 = CharsetOptions.Balance
        // @Assert(src2.toString(), "Balance")
        var src3 = CharsetOptions.Advanced
        // @Assert(src3.toString(), "Advanced")
        var src4 = CharsetOptions.Extra
        // @Assert(src4.toString(), "Extra")
        var src5 = CharsetOptions.CjkDefault
        // @Assert(src5.toString(), "CjkDefault")
        var src6 = CharsetOptions.CyrDefault
        // @Assert(src6.toString(), "CyrDefault")
        var src7 = CharsetOptions.AraDefault
        // @Assert(src7.toString(), "AraDefault")
    }

}
