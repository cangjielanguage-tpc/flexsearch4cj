// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from flexSearch4cj import flexSearch4cj.*
from std import unittest.*
from std import unittest.testmacro.*
main() {
    let test = CommonTest()
    test.CommonTest1()
    test.CommonTest2()
    test.CommonTest3()
    test.CommonTest4()
    test.CommonTest5()
    return 0
}

@Test
public class CommonTest {

    @TestCase
    public func CommonTest1(): Unit {
        let src = Common.parse_option("sdfewqt", false)
        @Assert((src as String).getOrThrow(), "sdfewqt")
    }

    @TestCase
    public func CommonTest2(): Unit {
        let src = Common.parse_option("!@@$%^&*)))-----", false)
        @Assert((src as String).getOrThrow(), "!@@$%^&*)))-----")
    }

    @TestCase
    public func CommonTest3(): Unit {
        let src = Common.parse_option("你好中国", false)
        @Assert((src as String).getOrThrow(), "你好中国")
    }

    @TestCase
    public func CommonTest4(): Unit {
        let src = Common.parse_option("你好中国!@@$%^&*)))-----", true)
        @Assert((src as String).getOrThrow(), "你好中国!@@$%^&*)))-----")
    }

    @TestCase
    public func CommonTest5(): Unit {
        let src = Common.parse_option("", true)
        @Assert((src as String).getOrThrow(), "")
    }

}
