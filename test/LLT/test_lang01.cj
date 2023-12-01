// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from flexSearch4cj import flexSearch4cj.*
from std import unittest.*
from std import unittest.testmacro.*
main() {
    let test = LangTest()
    test.LangTest1()
    test.LangTest2()
    return 0
}

@Test
public class LangTest {

    @TestCase
    public func LangTest1(): Unit {
        let src = Index.normalize("sdfewqt------")
        let src2 = Index.normalize("你好，中国")
        @Assert(src, "sdfewqt------")
    }

    @TestCase
    public func LangTest2(): Unit {
        let src = Index.normalize("--*//++++++++")
        let src2 = Index.normalize("@#￥￥#%&…………&（）")
        @Assert(src, "--*//++++++++")
    }
}
