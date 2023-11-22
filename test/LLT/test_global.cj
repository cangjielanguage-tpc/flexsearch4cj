// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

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
        Global.registerCharset("zs", "GBK")
        let res = Global.globalCharset.get("zs")
        if (res.getOrThrow() is String) {
            println((res.getOrThrow() as String).getOrThrow())
        }
        @Assert((res.getOrThrow() as String).getOrThrow(), "GBK")
    }

    @TestCase
    public func testRegisterLanguage(): Unit {
        Global.registerLanguage("ls", "US")
        let res = Global.globalLang.get("ls")
        if (res.getOrThrow() is String) {
            println((res.getOrThrow() as String).getOrThrow())
        }
        @Assert((res.getOrThrow() as String).getOrThrow(), "US")
    }
    
}
