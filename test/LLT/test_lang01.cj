// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from flexSearch4cj import flexSearch4cj.*
from std import unittest.*
from std import unittest.testmacro.*
main() {
    let test = LangTest()
    test.LangTest1()
    test.LangTest2()
    test.LangTest3()
    test.LangTest4()
    return 0
}

@Test
public class LangTest {

    @TestCase
    public func LangTest1(): Unit {
        let src = Index.normalize("sdfewqt------")
        @Assert(src, "sdfewqt------")
    }

    @TestCase
    public func LangTest2(): Unit {
        let src = Index.normalize("你好，中国")
        @Assert(src, "你好，中国")
    }

    @TestCase
    public func LangTest3(): Unit {
        let src = Index.normalize("@#￥￥#%&…………&（）")
        @Assert(src, "@#￥￥#%&…………&（）")
    }

    @TestCase
    public func LangTest4(): Unit {
        let src = Index.normalize("--*//++++++++")
        @Assert(src, "--*//++++++++")
    }
}
