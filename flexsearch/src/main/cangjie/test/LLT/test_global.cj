//// EXEC: cjc %import-path %L %l %f
//// EXEC: ./main

from flexSearch4cj import flexSearch4cj.*
from std import unittest.*
from std import unittest.testmacro.*

main(): Int64 {
    let testGlobal01 = TestGlobal01()
    testGlobal01.testRegisterCharset()
    testGlobal01.testRegisterLanguage()
    return 0
}

@Test
public class TestGlobal01 {

    @TestCase
    public func testRegisterCharset(): Unit {
        Global.registerCharset("zs", CharsetOptions.CjkDefault)
        let res = Global.globalCharset.get("zs")
        @Assert(res.isNone(), false)
    }

    @TestCase
    public func testRegisterLanguage(): Unit {
        let langus = LangUS()
        Global.registerLanguage("ls", langus)
        let res = Global.globalLang.get("ls")
        @Assert(refEq((res.getOrThrow() as LangUS).getOrThrow(), langus))
    }
    
}
